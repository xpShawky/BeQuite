# install-bequite.ps1 - install BeQuite (lightweight Claude Code workflow pack) into the current project.
#
# Primary use (run inside the project you want to enhance):
#   irm https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.ps1 | iex
# File execution with options:
#   & C:\dev\BeQuite\scripts\install-bequite.ps1 -FromLocal C:\dev\BeQuite -Force
# Options through iex: set $env:BEQUITE_FROM_LOCAL / $env:BEQUITE_FORCE before the irm line.
#
# -Force re-installs commands and skills over an existing install.
# -Packs core,studio,business (or $env:BEQUITE_PACKS) picks the packs; core is always installed; default: all three,
#   or the choice saved in .bequite\state\PACKS.md by an earlier install, so updates keep the same packs.
# -Agents (or $env:BEQUITE_AGENTS) claude|all|codex,cursor,antigravity,opencode,copilot,gemini also sets the
#   project up for other agents (skills in .agents\skills\, a BeQuite block in AGENTS.md); default: claude
#   alone, or the choice saved in .bequite\state\OTHER_AGENTS.md, so updates repeat it.
# Delegate skills are installed by default: the delegate-skills of the agent command-line tools found on this
#   machine (amElnagdy/delegate-skills by Ahmed Nagdy, MIT), through npx; a failure only warns.
#   $env:BEQUITE_WITH_DELEGATE='0' skips them. $env:BEQUITE_DELEGATE_DRYRUN='1' prints the command and runs nothing.
# A file you changed is NEVER overwritten: it stays, and the new version is written beside it as <file>.new.
# The hashes that tell the two apart are in .bequite\state\INSTALL_MANIFEST.txt.
#
# Rules for this file (checked by scripts/bq_check.py): pure ASCII, no BOM, no param()/CmdletBinding
# block (Invoke-Expression cannot run one), and no `exit` (it would close the user's shell under iex).

$BqFromLocal = if ($env:BEQUITE_FROM_LOCAL) { $env:BEQUITE_FROM_LOCAL } else { "" }
$BqForce = [bool]($env:BEQUITE_FORCE)
$BqPacks = if ($env:BEQUITE_PACKS) { $env:BEQUITE_PACKS } else { "" }
$BqAgents = if ($env:BEQUITE_AGENTS) { $env:BEQUITE_AGENTS } else { "" }
$BqWithDelegate = ($env:BEQUITE_WITH_DELEGATE -ne "0")
for ($i = 0; $i -lt $args.Count; $i++) {
  switch -regex ("$($args[$i])") {
    '^-+[Ff]rom[Ll]ocal$' { if ($i + 1 -lt $args.Count) { $i++; $BqFromLocal = "$($args[$i])" } }
    '^-+[Ff]orce$'        { $BqForce = $true }
    '^-+[Pp]acks$'        { if ($i + 1 -lt $args.Count) { $i++; $BqPacks = "$($args[$i])" } }
    '^-+[Aa]gents$'       { if ($i + 1 -lt $args.Count) { $i++; $BqAgents = "$($args[$i])" } }
    '^-+[Ww]ith[Dd]elegate$' { $BqWithDelegate = $true }
  }
}

function Install-BeQuite([string]$FromLocal, [bool]$Force, [string]$Packs, [string]$Agents, [bool]$WithDelegate) {
  $ErrorActionPreference = "Stop"
  $Version = "v6.1.0"
  $RepoUrl = "https://github.com/xpShawky/BeQuite.git"
  $Target = (Get-Location).Path
  $Utf8NoBom = New-Object System.Text.UTF8Encoding $false

  function Section($t) { Write-Host ""; Write-Host "==> $t" -ForegroundColor Yellow }
  function Fail($t) { Write-Host ""; Write-Host "FATAL: $t" -ForegroundColor Red; Write-Host "" }

  # --- keep the owner's changes: the same rules as .claude/bequite/bin/bq-place.sh (read them there) ---
  $script:BqBin = @(); $script:BqKept = @(); $script:BqGone = @(); $script:BqMoved = 0; $script:BqSaved = 0; $script:BqWrote = 0; $script:BqReplaced = 0
  $ManifestRel = ".bequite/state/INSTALL_MANIFEST.txt"
  function PathOf([string]$rel) { return (Join-Path $Target $rel.Replace('/', '\')) }
  function NewMap { return (New-Object 'System.Collections.Generic.Dictionary[string,string]' ([StringComparer]::Ordinal)) }
  function StripCr([byte[]]$bytes) {   # Latin-1 maps every byte to one character and back
    if ([Array]::IndexOf($bytes, [byte]13) -lt 0) { return ,$bytes }
    $l1 = [System.Text.Encoding]::GetEncoding(28591)
    return ,($l1.GetBytes($l1.GetString($bytes).Replace("`r", "")))
  }
  function HashBytes([byte[]]$bytes) {
    $bytes = StripCr $bytes
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace("-", "").ToLower() } finally { $sha.Dispose() }
  }
  $script:UndoFiles = $null; $script:UndoAdded = @()
  function NoteOld([string]$path) {   # before changing a file: keep its bytes, or note that it is new
    if ($null -eq $script:UndoFiles) { return }
    $k = [System.IO.Path]::GetFullPath($path)
    if ($script:UndoFiles.ContainsKey($k) -or ($script:UndoAdded -contains $k)) { return }
    if (Test-Path -LiteralPath $k -PathType Leaf) { $script:UndoFiles[$k] = [System.IO.File]::ReadAllBytes($k) } else { $script:UndoAdded += $k }
  }
  function UndoAll([string]$folder) {
    if ($null -eq $script:UndoFiles) { return }
    foreach ($k in $script:UndoAdded) {
      if (Test-Path -LiteralPath $k -PathType Leaf) {
        $to = Join-Path $folder $k.Substring($Target.Length).TrimStart('\')
        New-Item -ItemType Directory -Force (Split-Path $to -Parent) | Out-Null
        Move-Item -LiteralPath $k $to -Force
      }
    }
    foreach ($k in $script:UndoFiles.Keys) {
      New-Item -ItemType Directory -Force (Split-Path $k -Parent) | Out-Null
      [System.IO.File]::WriteAllBytes($k, $script:UndoFiles[$k])
    }
    $script:UndoFiles = $null
  }
  function IsLink([string]$path) { $i = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue; return ($i -and $i.LinkType) }
  function FreeName([string]$path) { $n = $path; $i = 2; while (Get-Item -LiteralPath $n -Force -ErrorAction SilentlyContinue) { $n = "$path-$i"; $i++ }; return $n }
  # write $from beside $file as .new; an older .new is replaced only when it is exactly what the pack wrote last time
  function Sidecar([string]$file, [string]$from, [string]$last) {
    $to = $file + ".new"
    if (Get-Item -LiteralPath $to -Force -ErrorAction SilentlyContinue) {
      if ((IsLink $to) -or $last -eq "" -or (HashFile $to) -ne $last) { $to = FreeName $to }
    }
    PutFile $from $to
  }
  function HashFile([string]$path) { return (HashBytes ([System.IO.File]::ReadAllBytes($path))) }
  function HashText([string]$text) { return (HashBytes ($Utf8NoBom.GetBytes($text))) }
  function ReadHashLines([string]$path) {
    $out = @()
    if (Test-Path -LiteralPath $path) {
      foreach ($l in [System.IO.File]::ReadAllLines($path)) { if ($l -cmatch '^([0-9a-f]{64})  (.+)$') { $out += ,@($Matches[1], $Matches[2]) } }
    }
    return ,$out
  }
  function WriteManifest($map) {
    $keys = New-Object 'System.Collections.Generic.List[string]' (,[string[]]@($map.Keys)); $keys.Sort([StringComparer]::Ordinal)
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append("# BeQuite $Version`n")
    [void]$sb.Append("# BeQuite install manifest: the sha256 (CR ignored) of every file as the pack wrote it.`n")
    [void]$sb.Append("# An update replaces only files that still match. Do not edit; deleting it makes the next update cautious.`n")
    foreach ($k in $keys) { [void]$sb.Append($map[$k] + "  " + $k + "`n") }
    $mf = PathOf $ManifestRel
    New-Item -ItemType Directory -Force (Split-Path $mf -Parent) | Out-Null
    NoteOld $mf
    [System.IO.File]::WriteAllText($mf, $sb.ToString(), $Utf8NoBom)
  }
  function LoadManifest { $m = NewMap; foreach ($x in (ReadHashLines (PathOf $ManifestRel))) { $m[$x[1]] = $x[0] }; return ,$m }
  function PutFile([string]$from, [string]$to) {
    NoteOld $to
    $dir = Split-Path $to -Parent
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }
    [System.IO.File]::Copy($from, $to, $true)
  }
  function AsideFile([string]$rel, [string]$folder, [bool]$move) {
    $to = Join-Path $folder $rel.Replace('/', '\')
    New-Item -ItemType Directory -Force (Split-Path $to -Parent) | Out-Null
    if ($move) { NoteOld (PathOf $rel); Move-Item -LiteralPath (PathOf $rel) $to -Force } else { Copy-Item -LiteralPath (PathOf $rel) $to -Force }
  }
  # $stage: folder of files at their project-relative paths; $domain: main | agents
  function PlaceStage([string]$stage, [string]$domain) {
    $N = NewMap; $M = LoadManifest; $had = $M.Count -gt 0
    $root = (Resolve-Path $stage).Path.TrimEnd('\')
    Get-ChildItem -LiteralPath $root -Recurse -File -Force | ForEach-Object {
      $bytes = [System.IO.File]::ReadAllBytes($_.FullName)
      if ([Array]::IndexOf($bytes, [byte]13) -ge 0) { [System.IO.File]::WriteAllBytes($_.FullName, (StripCr $bytes)) }
      $N[$_.FullName.Substring($root.Length + 1).Replace('\', '/')] = (HashFile $_.FullName)
    }
    $B = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
    $old = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
    foreach ($x in $Baseline) {
      $bp = $x[1]
      if ($domain -eq "agents") {
        if ($bp.StartsWith(".claude/skills/")) { $bp = ".agents" + $bp.Substring(7) } elseif (-not $bp.StartsWith(".agents/")) { continue }
      }
      [void]$B.Add($x[0] + $bp); [void]$old.Add($bp)
    }
    foreach ($k in $M.Keys) { [void]$old.Add($k) }
    $inDomain = { param($q) ($q.StartsWith(".agents/")) -eq ($domain -eq "agents") }
    $isKnown = { param($q, $h) if ($M.ContainsKey($q)) { $M[$q] -eq $h } else { $B.Contains($h + $q) } }
    $stay = @()
    foreach ($q in @($N.Keys)) {
      $disk = PathOf $q; $src = Join-Path $root $q.Replace('/', '\')
      $there = Get-Item -LiteralPath $disk -Force -ErrorAction SilentlyContinue
      if ($there -and ($there.PSIsContainer -or $there.LinkType)) { if (-not $q.StartsWith(".bequite/")) { $script:BqKept += "$q (a link, or a folder in the way)" }; continue }
      if (-not $there) { PutFile $src $disk; $script:BqWrote++; continue }
      $d = HashFile $disk
      if ($d -eq $N[$q]) { continue }
      if ($q -cmatch '^\.bequite/(OWNER\.md|ACTIVE\.md|gold/|state/(BEQUITE_VERSION|UPDATE_SOURCE)\.md)') { continue }
      if (& $isKnown $q $d) { PutFile $src $disk; $script:BqReplaced++; continue }
      if ($q.StartsWith(".bequite/")) { continue }
      if ($q.StartsWith(".claude/bequite/bin/")) {   # the scripts that do the protecting are always the pack's
        $yours = FreeName ($disk + ".yours"); PutFile $disk $yours; PutFile $src $disk
        $script:BqBin += $yours.Substring($Target.Length + 1); continue
      }
      if (-not $Trust) { AsideFile $q "$Backup-replaced" $false; PutFile $src $disk; $script:BqSaved++; continue }
      if (-not ($M.ContainsKey($q) -and $M[$q] -eq $N[$q])) { $last = ""; if ($M.ContainsKey($q)) { $last = $M[$q] }; Sidecar $disk $src $last }
      $script:BqKept += $q
    }
    foreach ($q in @($old)) {
      if ($N.ContainsKey($q) -or $q.StartsWith(".bequite/") -or $q.EndsWith("#block") -or -not (& $inDomain $q)) { continue }
      $disk = PathOf $q
      if (-not (Test-Path -LiteralPath $disk -PathType Leaf)) { continue }
      if (& $isKnown $q (HashFile $disk)) {
        if ($q.StartsWith(".claude/hooks/")) {
          $used = @(".claude/settings.json", ".claude/settings.local.json") | Where-Object { (Test-Path (PathOf $_)) -and [System.IO.File]::ReadAllText((PathOf $_)).Contains($q.Substring(8)) }
          if ($used) { Write-Host "  kept $q : your Claude Code settings still run it (remove it from the settings, then delete the file)"; if ($M.ContainsKey($q)) { $stay += $q }; continue }
        }
        AsideFile $q "$Backup-removed" $true; $script:BqMoved++
        $dir = Split-Path $disk -Parent
        for ($z = 0; $z -lt 2; $z++) { if ((Test-Path -LiteralPath $dir) -and @(Get-ChildItem -LiteralPath $dir -Force).Count -eq 0) { Remove-Item -LiteralPath $dir -Force; $dir = Split-Path $dir -Parent } else { break } }
      } elseif ($M.ContainsKey($q) -or (-not $had -and $Trust)) { $script:BqGone += $q }
    }
    $new = NewMap
    foreach ($q in $M.Keys) { if ($q.EndsWith("#block") -or ($stay -ccontains $q) -or -not (& $inDomain $q)) { $new[$q] = $M[$q] } }
    foreach ($q in $N.Keys) { $new[$q] = $N[$q] }
    WriteManifest $new
  }
  # the text between the two marker lines of a file, under the same rule; returns the status line
  function PlaceBlock([string]$name, [string]$text) {
    $rx = '(?ms)^<!-- BEQUITE -->[ \t]*\r?$.*?^<!-- /BEQUITE -->[ \t]*\r?$'
    $norm = { param($s) (($s.Replace("`r", "") -split "`n") -join "`n").TrimEnd("`n") + "`n" }
    $bm = [regex]::Match($text, $rx); 
    if (-not $bm.Success) { throw "the new version has no BeQuite block for $name" }
    $block = & $norm $bm.Value; $nh = HashText $block
    $file = PathOf $name; $key = "$name#block"; $M = LoadManifest
    $blockFile = Join-Path $Stage "block.tmp"; [System.IO.File]::WriteAllText($blockFile, $block, $Utf8NoBom)
    if (IsLink $file) {
      Sidecar ($file + ".bequite-block") $blockFile ""; $script:BqKept += "$name (a link)"
      return "$name is a link: left alone, the section is in $name.bequite-block.new"
    }
    NoteOld $file
    if (-not (Test-Path -LiteralPath $file)) {
      [System.IO.File]::WriteAllText($file, "# $name`n`n" + $block, $Utf8NoBom); $status = "created $name"
    } else {
      $cur = [System.IO.File]::ReadAllText($file); $dm = [regex]::Match($cur, $rx)
      if (-not $dm.Success) {
        [System.IO.File]::WriteAllText($file, $cur + "`n---`n`n" + $block, $Utf8NoBom); $status = "appended the BeQuite section to $name"
      } else {
        $dh = HashText (& $norm $dm.Value)
        $known = $false
        if ($M.ContainsKey($key)) { $known = $M[$key] -eq $dh }
        else { $known = (-not $Trust) -or (@($Baseline | Where-Object { $_[0] -eq $dh -and $_[1] -ceq $key }).Count -gt 0) }
        if ($dh -eq $nh) { $status = "the BeQuite section in $name is current" }
        elseif ($known) {
          if (-not $Trust) { AsideFile $name "$Backup-replaced" $false }
          [System.IO.File]::WriteAllText($file, $cur.Substring(0, $dm.Index) + $block.TrimEnd("`n") + $cur.Substring($dm.Index + $dm.Length), $Utf8NoBom)
          $status = "refreshed the BeQuite section in $name"
        } else {
          if (-not ($M.ContainsKey($key) -and $M[$key] -eq $nh)) { $last = ""; if ($M.ContainsKey($key)) { $last = $M[$key] }; Sidecar ($file + ".bequite-block") $blockFile $last }
          $script:BqKept += "$name (the BeQuite section)"
          $status = "kept your edited BeQuite section in $name (the new one: $name.bequite-block.new)"
        }
      }
    }
    $M[$key] = $nh; WriteManifest $M
    return $status
  }
  function SetLine([string]$rel, [string]$label, [string]$value, [string]$whole) {
    $f = PathOf $rel; NoteOld $f; $rx = '(?m)^\*\*' + $label + ':\*\*[^\r\n]*'
    if ((Test-Path -LiteralPath $f) -and [regex]::IsMatch([System.IO.File]::ReadAllText($f), $rx)) {
      $whole = [regex]::Replace([System.IO.File]::ReadAllText($f), $rx, ("**" + $label + ":** " + $value.Replace('$', '$$')))
    } elseif ((Test-Path -LiteralPath $f) -and (Get-Item -LiteralPath $f).Length -gt 0) {
      $whole = [System.IO.File]::ReadAllText($f).TrimEnd() + "`n`n**" + $label + ":** " + $value + "`n"
    }
    [System.IO.File]::WriteAllText($f, $whole, $Utf8NoBom)
  }
  function ReportKept {
    if ($script:BqKept.Count -gt 0) {
      Write-Host "  kept $($script:BqKept.Count) file(s) you changed; where the pack has a newer version it is beside yours as .new:"
      foreach ($k in $script:BqKept) { Write-Host "    $k" }
    }
    if ($script:BqBin.Count -gt 0) { Write-Host "  the pack's own scripts were refreshed; your edited copies:"; foreach ($k in $script:BqBin) { Write-Host "    $k" } }
    if ($script:BqGone.Count -gt 0) { Write-Host "  no longer part of the pack, kept because you changed them:"; foreach ($k in $script:BqGone) { Write-Host "    $k" } }
    if ($script:BqMoved -gt 0) { Write-Host "  $($script:BqMoved) file(s) the pack no longer ships moved to .bequite\backups\" }
    if ($script:BqSaved -gt 0) { Write-Host "  $($script:BqSaved) file(s) of an older install replaced; the old copies are in .bequite\backups\" }
    $script:BqKept = @(); $script:BqGone = @(); $script:BqBin = @(); $script:BqMoved = 0; $script:BqSaved = 0
  }

  Write-Host ""
  Write-Host "  BeQuite installer ($Version)" -ForegroundColor Yellow
  Write-Host "  Target: $Target"

  # --- 1. Existing install? ------------------------------------------------
  if ((Test-Path ".\.claude\commands\bequite.md") -and -not $Force) {
    Write-Host ""
    Write-Host "BeQuite is already installed here." -ForegroundColor Yellow
    Write-Host "Re-run with -Force (or `$env:BEQUITE_FORCE=1) to refresh commands and skills. Your .bequite memory is never overwritten."
    return
  }

  # --- 2. Source ------------------------------------------------------------
  $Tmp = $null
  if ($FromLocal -ne "") {
    if (-not (Test-Path $FromLocal)) { Fail "'$FromLocal' does not exist."; return }
    $Source = (Resolve-Path $FromLocal).Path
    Section "Using local BeQuite source at $Source"
  } else {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Fail "git not found. Install git or set `$env:BEQUITE_FROM_LOCAL."; return }
    Section "Downloading BeQuite from $RepoUrl"
    $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("bequite-installer-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
    & git clone --quiet --depth 1 $RepoUrl $Tmp
    if ($LASTEXITCODE -ne 0) { Fail "git clone failed."; return }
    $Source = $Tmp
  }
  $TplRoot = Join-Path $Source "templates\bequite"
  if (-not (Test-Path $TplRoot)) { Fail "$Source has no templates\bequite (old or wrong source)."; return }
  # the source's VERSION file is the version being installed (the constant above is only the fallback)
  $VerFile = Join-Path $Source "VERSION"
  if (Test-Path $VerFile) { $Version = "v" + [System.IO.File]::ReadAllText($VerFile).Trim().TrimStart('v') }
  $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
  # packs: the argument, else the choice saved by an earlier install, else all three; core is always in
  if ($Packs -eq "" -and (Test-Path ".\.bequite\state\PACKS.md")) {
    $pm = [regex]::Match([System.IO.File]::ReadAllText((Join-Path $Target ".bequite\state\PACKS.md")), '(?m)^\*\*Packs:\*\* *([^\r\n]*)')
    if ($pm.Success) { $Packs = $pm.Groups[1].Value }
  }
  if ($Packs -eq "") { $Packs = "core,studio,business" }
  $packList = @("core") + @($Packs.Split(",") | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" -and $_ -ne "core" })
  $Packs = ($packList | Select-Object -Unique) -join ","
  # agents: the argument, else the choice saved by an earlier install, else Claude Code alone
  $allAgents = @("claude", "codex", "cursor", "antigravity", "opencode", "copilot", "gemini")
  if ($Agents -eq "" -and (Test-Path ".\.bequite\state\OTHER_AGENTS.md")) {
    $am = [regex]::Match([System.IO.File]::ReadAllText((Join-Path $Target ".bequite\state\OTHER_AGENTS.md")), '(?m)^\*\*Agents:\*\* *([^\r\n]*)')
    if ($am.Success) { $Agents = $am.Groups[1].Value }
  }
  if ($Agents.Trim() -eq "") { $Agents = "claude" }
  $wanted = @($Agents.ToLower().Split(",") | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" })
  if ($wanted -contains "all") { $wanted = $allAgents }
  $agentList = @("claude")
  foreach ($ag in $wanted) {
    if ($allAgents -contains $ag) { if (-not ($agentList -contains $ag)) { $agentList += $ag } }
    else { Write-Host "unknown agent: $ag (known: $($allAgents -join ','), all)" -ForegroundColor Red }
  }
  $Agents = $agentList -join ","
  $excluded = @{}
  $packsFile = Join-Path $Source ".claude\bequite\PACKS.txt"
  if (Test-Path $packsFile) {
    foreach ($line in [System.IO.File]::ReadAllLines($packsFile)) {
      $parts = $line.Trim() -split '\s+', 2
      if ($parts.Count -lt 2 -or $parts[0].StartsWith("#")) { continue }
      if (-not ($packList -contains $parts[0])) { $excluded[$parts[1]] = $true }
    }
  }

  $Stage = $null
  try {
    # --- 3. Commands, skills, hooks, memory scaffold -----------------------
    # Everything is staged first, then placed by PlaceStage, which never overwrites a file the owner changed.
    Section "Installing commands and skills"
    $Backup = Join-Path $Target ".bequite\backups\$Stamp"
    $baseFile = Join-Path $Source ".claude\bequite\baseline.txt"
    $Baseline = ReadHashLines $baseFile
    # $Trust = $false only for a project that says it is v1 to v4 (no hash record exists for those): what differs there
    # is copied to backups, then replaced. Anything unknown counts as the owner's and is kept.
    $Trust = $true; $was = ""
    $vmd = PathOf ".bequite/state/BEQUITE_VERSION.md"
    if (Test-Path $vmd) { $was = [regex]::Match([System.IO.File]::ReadAllText($vmd), '(?m)^\*\*Version:\*\* *(\S*)').Groups[1].Value }
    $mf0 = PathOf $ManifestRel
    if (Test-Path $mf0) {
      # a failed update by an older updater puts the old files back but not the record: a record of another version is no record
      $rec = [regex]::Match([System.IO.File]::ReadAllText($mf0), '(?m)^# BeQuite (v[0-9]\S*)').Groups[1].Value
      $listed = [regex]::Match([System.IO.File]::ReadAllText($baseFile), '(?m)^# versions: *([^\r\n]*)').Groups[1].Value -split ' '
      if ($was -ne "" -and $was -ne $rec -and ($listed -ccontains $was)) {
        New-Item -ItemType Directory -Force (PathOf ".bequite/backups") | Out-Null
        Move-Item $mf0 "$Backup-stale-manifest.txt" -Force
      }
    } elseif ($was -match '^v?[1-4]\.') { $Trust = $false }
    # everything from here on is journaled; an error puts the project back as it was
    $script:UndoFiles = @{}; $script:UndoAdded = @()
    $Stage = Join-Path ([System.IO.Path]::GetTempPath()) ("bequite-stage-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
    $sc = Join-Path $Stage ".claude"
    New-Item -ItemType Directory -Force "$sc\commands", "$sc\skills", "$sc\agents" | Out-Null
    Get-ChildItem (Join-Path $Source ".claude\commands") -Filter "*.md" | ForEach-Object {
      if (-not $excluded.ContainsKey("commands/" + $_.Name)) { Copy-Item $_.FullName "$sc\commands\" }
    }
    Get-ChildItem (Join-Path $Source ".claude\skills") -Directory -Filter "bequite-*" | ForEach-Object {
      if (-not $excluded.ContainsKey("skills/" + $_.Name)) { Copy-Item -Path $_.FullName -Destination (Join-Path "$sc\skills" $_.Name) -Recurse }
    }
    Copy-Item -Path (Join-Path $Source "agents\bq-*.md") -Destination "$sc\agents\"
    Copy-Item -Path (Join-Path $Source ".claude\bequite") -Destination "$sc\bequite" -Recurse
    Get-ChildItem "$sc\bequite\playbooks" -Filter "*.md" -ErrorAction SilentlyContinue | Where-Object { $excluded.ContainsKey("bequite/playbooks/" + $_.Name) } | Remove-Item -Force
    if (Test-Path (Join-Path $Source ".claude\hooks")) { Copy-Item -Path (Join-Path $Source ".claude\hooks") -Destination "$sc\hooks" -Recurse }
    foreach ($ex in @("settings.json.example", "settings.windows.json.example")) {
      if (Test-Path (Join-Path $Source ".claude\$ex")) { Copy-Item (Join-Path $Source ".claude\$ex") "$sc\$ex" }
    }
    if (Test-Path (Join-Path $Source "commands.md")) { Copy-Item (Join-Path $Source "commands.md") "$Stage\commands.md" }
    $agentsBlock = [System.IO.File]::ReadAllText((Join-Path $Source "templates\AGENTS.bequite.md")).Replace("{{VERSION}}", $Version).Replace("`r", "")
    [System.IO.File]::WriteAllText("$sc\bequite\AGENTS.bequite.md", $agentsBlock, $Utf8NoBom)
    Copy-Item -Path $TplRoot -Destination "$Stage\.bequite" -Recurse -Force
    Get-ChildItem "$Stage\.bequite" -Recurse -File -Force | ForEach-Object {
      $text = [System.IO.File]::ReadAllText($_.FullName)
      if ($text.Contains("{{VERSION}}")) { [System.IO.File]::WriteAllText($_.FullName, $text.Replace("{{VERSION}}", $Version), $Utf8NoBom) }
    }
    Get-ChildItem $Stage -Recurse -Directory -Filter "__pycache__" | Remove-Item -Recurse -Force
    $hadSourceMd = Test-Path ".\.bequite\state\UPDATE_SOURCE.md"
    PlaceStage $Stage "main"

    # v3 and v4 files that later versions removed (no hash record exists for them): moved aside, never deleted
    $moved = 0
    $removedList = Join-Path $Source ".claude\bequite\REMOVED.txt"
    if (-not $Trust -and (Test-Path $removedList)) {
      foreach ($line in [System.IO.File]::ReadAllLines($removedList)) {
        $p = $line.Trim()
        if ($p -eq "" -or $p.StartsWith("#") -or $p.Contains("..")) { continue }
        if ($p.StartsWith("hooks/")) {
          $usedBy = @(".\.claude\settings.json", ".\.claude\settings.local.json") | Where-Object { (Test-Path $_) -and ([System.IO.File]::ReadAllText((Resolve-Path $_).Path).Contains($p)) }
          if ($usedBy) { Write-Host "  kept .claude\$p : your Claude Code settings still run it (remove it from the settings, then delete the file)"; continue }
        }
        if (Test-Path (PathOf ".claude/$p")) { AsideFile ".claude/$p" "$Backup-removed" $true; $moved++ }
      }
    }
    $nCmd = @(Get-ChildItem ".\.claude\commands" -Filter *.md).Count
    $nSkill = @(Get-ChildItem ".\.claude\skills" -Directory -Filter "bequite-*").Count
    $nAgent = @(Get-ChildItem ".\.claude\agents" -Filter "bq-*.md" -ErrorAction SilentlyContinue).Count
    Write-Host "  $nCmd commands, $nSkill skills, $nAgent subagents (packs: $Packs)" -ForegroundColor Green
    Write-Host "  $($script:BqWrote) files added, $($script:BqReplaced) refreshed (a file you changed is never overwritten)"
    if ($moved -gt 0) { Write-Host "  $moved file(s) of an old version moved to .bequite\backups\$Stamp-removed\" }
    Write-Host "  safety hooks are copied but NOT active"

    # --- 4. Choices and version ---------------------------------------------
    Section "Preparing .bequite memory"

    # the pack choice is remembered so updates install the same packs
    New-Item -ItemType Directory -Force ".\.bequite\state" | Out-Null
    $packsMd = "# BeQuite packs`n`n**Packs:** $Packs`n`nChange with: set `$env:BEQUITE_PACKS and `$env:BEQUITE_FORCE=1 before the installer line (or --packs with install-bequite.sh).`n"
    SetLine ".bequite/state/PACKS.md" "Packs" $Packs $packsMd
    # the agents choice too (the file name avoids AGENTS.md: several agents read every AGENTS.md they find)
    $agentsMd = "# BeQuite agents`n`n**Agents:** $Agents`n`nChange with: set `$env:BEQUITE_AGENTS (all, or codex,cursor,...) and `$env:BEQUITE_FORCE=1 before the installer line (or --agents with install-bequite.sh).`n"
    SetLine ".bequite/state/OTHER_AGENTS.md" "Agents" $Agents $agentsMd
    NoteOld (PathOf ".bequite/state/BEQUITE_VERSION.md"); NoteOld (PathOf ".bequite/state/UPDATE_SOURCE.md")
    # version metadata is not memory: it always says what is installed now
    $vf = Join-Path $Target ".bequite\state\BEQUITE_VERSION.md"
    if (Test-Path $vf) {
      $vt = [System.IO.File]::ReadAllText($vf)
      $m = [regex]::Match($vt, '(?m)^\*\*Version:\*\* *([^\r\n]*)')
      $oldV = if ($m.Success) { $m.Groups[1].Value.Trim() } else { "" }
      if ($oldV -ne $Version) {
        # '$' in a replacement string is a .NET substitution token, so the values are escaped
        $vt = [regex]::Replace($vt, '(?m)^\*\*Version:\*\*[^\r\n]*', ("**Version:** " + $Version.Replace('$', '$$')))
        $vt = [regex]::Replace($vt, '(?m)^\*\*Previous version:\*\*[^\r\n]*', ("**Previous version:** " + $oldV.Replace('$', '$$')))
        $vt = [regex]::Replace($vt, '(?m)^\(none yet\)\r?\n', "")
        $vt = $vt.TrimEnd() + "`n- " + (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ") + ": $oldV -> $Version`n"
        [System.IO.File]::WriteAllText($vf, $vt, $Utf8NoBom)
        Write-Host "  version metadata: $oldV -> $Version"
      }
    }
    # a first install from a local clone keeps updating from that clone (change it in UPDATE_SOURCE.md)
    $sf = Join-Path $Target ".bequite\state\UPDATE_SOURCE.md"
    if (-not $hadSourceMd -and $FromLocal -ne "" -and -not $env:BEQUITE_INSTALLED_FROM -and (Test-Path $sf)) {
      $st = [System.IO.File]::ReadAllText($sf)
      $st = [regex]::Replace($st, '(?m)^\*\*Source type:\*\*[^\r\n]*', "**Source type:** local")
      $st = [regex]::Replace($st, '(?m)^\*\*Repo URL or local path:\*\*[^\r\n]*', ("**Repo URL or local path:** " + $Source.Replace('\', '/').Replace('$', '$$')))
      [System.IO.File]::WriteAllText($sf, $st, $Utf8NoBom)
      Write-Host "  updates will come from $Source (UPDATE_SOURCE.md)"
    }
    # the automatic update switch is always visible (older memory files have no such line)
    if (Test-Path $sf) {
      $st = [System.IO.File]::ReadAllText($sf)
      if (-not [regex]::IsMatch($st, '(?m)^\*\*Auto update:\*\*')) {
        [System.IO.File]::WriteAllText($sf, $st.TrimEnd() + "`n`n**Auto update:** on (BeQuite installs new official releases by itself; set to off to be told instead)`n", $Utf8NoBom)
        Write-Host "  added the Auto update switch to UPDATE_SOURCE.md (on)"
      }
    }

    # --- 5. CLAUDE.md ---------------------------------------------------------
    Section "Updating CLAUDE.md"
    Write-Host ("  " + (PlaceBlock "CLAUDE.md" ([System.IO.File]::ReadAllText((Join-Path $Source "templates\CLAUDE.bequite.md")).Replace("{{VERSION}}", $Version))))
    ReportKept

    # --- 6. Other agents (AGENTS.md + .agents\skills\) -------------------------
    # same result as .claude/bequite/bin/bq-mirror.sh, in PowerShell (bash may be missing on Windows)
    if ($Agents -ne "claude") {
      Section ("Setting up other agents (" + $Agents.Substring(7) + ")")
      $mark = "<!-- generated by BeQuite bq-mirror.sh: edit the command file, not this one -->"
      $dest = Join-Path $Target ".agents\skills"
      $agStage = Join-Path $Stage "agents-stage"
      $agSkills = Join-Path $agStage ".agents\skills"
      New-Item -ItemType Directory -Force $dest, $agSkills | Out-Null
      $nSk = 0
      Get-ChildItem ".\.claude\skills" -Directory -Filter "bequite-*" | ForEach-Object { Copy-Item -Path $_.FullName -Destination (Join-Path $agSkills $_.Name) -Recurse; $nSk++ }
      Get-ChildItem $agSkills -Recurse -Directory -Filter "__pycache__" | Remove-Item -Recurse -Force
      Get-ChildItem $agSkills -Recurse -File -Filter "*.new" | Remove-Item -Force
      $nCs = 0; $skippedCs = @()
      Get-ChildItem ".\.claude\commands" -Filter "*.md" | ForEach-Object {
        $name = $_.BaseName
        $mine = Join-Path $dest "$name\SKILL.md"
        if ((Test-Path $mine) -and -not ([System.IO.File]::ReadAllText($mine).Contains($mark))) { $skippedCs += $name; return }
        $dir = Join-Path $agSkills $name
        $skillFile = Join-Path $dir "SKILL.md"
        $text = [System.IO.File]::ReadAllText($_.FullName).Replace("`r", "")
        $desc = '"BeQuite command"'
        $fm = [regex]::Match($text, '^---\n([\s\S]*?)\n---')
        if ($fm.Success) {
          $dm = [regex]::Match($fm.Groups[1].Value, '(?m)^description:[ \t]*(.*)$')
          if ($dm.Success) {
            $v = $dm.Groups[1].Value.TrimEnd()
            if ($v.Length -ge 2 -and $v.StartsWith('"') -and $v.EndsWith('"')) { $desc = $v }
            else {
              if ($v.Length -ge 2 -and $v.StartsWith("'") -and $v.EndsWith("'")) { $v = $v.Substring(1, $v.Length - 2).Replace("''", "'") }
              $desc = '"' + $v.Replace('\', '\\').Replace('"', '\"') + '"'
            }
          }
        }
        New-Item -ItemType Directory -Force $dir | Out-Null
        $body = "---`nname: $name`ndescription: $desc`n---`n$mark`n`n# $name (BeQuite command)`n`n" +
          "Open ``.claude/commands/$name.md`` and follow it exactly, step by step, as the procedure for this turn.`n`n" +
          "- Whatever the user typed after the skill name is the command's arguments: use it wherever the file says ```$ARGUMENTS``.`n" +
          "- Read the BeQuite block in ``AGENTS.md`` first if you have not read it in this session.`n" +
          "- The command file is the single source. This skill is only a pointer to it.`n"
        [System.IO.File]::WriteAllText($skillFile, $body, $Utf8NoBom)
        $nCs++
      }
      PlaceStage $agStage "agents"
      $agStatus = PlaceBlock "AGENTS.md" $agentsBlock
      Write-Host "  $nSk skills copied to .agents\skills\, $nCs command skills written there (.agents\skills\<command>\SKILL.md)" -ForegroundColor Green
      Write-Host "  $agStatus"
      if ($skippedCs.Count -gt 0) { Write-Host ("  skipped (a skill of yours has the same name): " + ($skippedCs -join " ")) }
      ReportKept
      if ($agentList -contains "gemini") { Write-Host '  Gemini CLI reads AGENTS.md only when asked to: add  "context": {"fileName": ["AGENTS.md", "GEMINI.md"]}  to .gemini\settings.json' }
    }

    $script:UndoFiles = $null   # done: nothing to put back from here on

    # --- 7. Delegate skills (optional) ----------------------------------------
    # amElnagdy/delegate-skills (MIT): one skill per agent command-line tool, so this session can hand it a job.
    # BeQuite uses them when installed and never copies them into the pack. A failure here never fails the install.
    $delegateFound = @("codex", "cursor-agent", "agy", "opencode", "copilot", "aider", "claude") | Where-Object { Get-Command $_ -ErrorAction SilentlyContinue }
    if ($env:BEQUITE_INSTALLED_FROM) { $WithDelegate = $false }   # an automatic update installs BeQuite only
    if ($WithDelegate) {
      Section "Delegate skills"
      if (@($delegateFound).Count -eq 0) {
        Write-Host "  no supported agent command-line tool found on the PATH (codex, cursor-agent, agy, opencode, copilot, aider, claude); nothing to install"
      } else {
        $dargs = @("--yes", "skills", "add", "amElnagdy/delegate-skills")
        foreach ($t in $delegateFound) {
          if ($t -eq "cursor-agent") { $dargs += @("--skill", "cursor-delegate") } else { $dargs += @("--skill", "$t-delegate") }
        }
        $dargs += @("--skill", "delegate-setup", "--global", "--agent", "claude-code", "--copy", "--yes")
        $dcmd = "npx " + ($dargs -join " ")
        Write-Host ("  tools found: " + (@($delegateFound) -join " "))
        if ($env:BEQUITE_DELEGATE_DRYRUN -eq "1") {
          Write-Host "  dry run, would run: $dcmd"
        } elseif (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
          Write-Host "  npx not found. Install Node.js, then run: $dcmd" -ForegroundColor Yellow
        } else {
          try {
            & npx @dargs
            if ($LASTEXITCODE -eq 0) { Write-Host "  delegate skills installed" -ForegroundColor Green }
            else { Write-Host "  warning: the delegate skills step failed (exit $LASTEXITCODE); BeQuite itself is installed. To retry: $dcmd" -ForegroundColor Yellow }
          } catch {
            Write-Host "  warning: the delegate skills step failed ($($_.Exception.Message)); BeQuite itself is installed. To retry: $dcmd" -ForegroundColor Yellow
          }
        }
      }
      Write-Host "  These skills are another author's code and run with your agent's permissions: review them before use."
    } elseif (@($delegateFound | Where-Object { $_ -ne "claude" }).Count -gt 0) {
      Write-Host ""
      Write-Host "  Tip: agent command-line tools found here. Delegate skills were skipped (`$env:BEQUITE_WITH_DELEGATE='0'); unset it and re-run to install them (another author's code)."
    }

    # --- 8. Done --------------------------------------------------------------
    Section "BeQuite $Version installed"
    Write-Host ""
    Write-Host "  In Claude Code, start with:"
    Write-Host "    /bequite        menu: project state + next recommended commands"
    Write-Host "    /bequite help   the 14 commands and their modes (also commands.md)"
    Write-Host "    /bq-auto `"..`"   autonomous runner; stops only at hard gates"
    if ($Agents -ne "claude") { Write-Host "  In other agents: `$bq-auto (Codex), /bq-auto (Cursor, Antigravity), @bq-auto (OpenCode); AGENTS.md lists them all." }
    Write-Host "  BeQuite checks for a new official release once per session and installs it (off switch: .bequite\state\UPDATE_SOURCE.md)."
    Write-Host ""
  } catch {
    $why = $_
    UndoAll "$Backup-failed"
    Fail "BeQuite was not installed ($why). Your files are as they were."
    throw
  } finally {
    if ($Stage -and (Test-Path $Stage)) { Remove-Item $Stage -Recurse -Force -ErrorAction SilentlyContinue }
    if ($Tmp -and (Test-Path $Tmp)) { Remove-Item $Tmp -Recurse -Force -ErrorAction SilentlyContinue }
  }
}

Install-BeQuite -FromLocal $BqFromLocal -Force $BqForce -Packs $BqPacks -Agents $BqAgents -WithDelegate $BqWithDelegate
