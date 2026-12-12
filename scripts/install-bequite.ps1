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
# -WithDelegate (or $env:BEQUITE_WITH_DELEGATE='1'; optional, off by default) also installs the delegate-skills of
#   the agent command-line tools found on this machine (amElnagdy/delegate-skills, MIT, another author's code),
#   through npx; a failure only warns. $env:BEQUITE_DELEGATE_DRYRUN='1' prints the command and runs nothing.
# Project memory in .bequite\ is NEVER overwritten (missing files are added).
#
# Rules for this file (checked by scripts/bq_check.py): pure ASCII, no BOM, no param()/CmdletBinding
# block (Invoke-Expression cannot run one), and no `exit` (it would close the user's shell under iex).

$BqFromLocal = if ($env:BEQUITE_FROM_LOCAL) { $env:BEQUITE_FROM_LOCAL } else { "" }
$BqForce = [bool]($env:BEQUITE_FORCE)
$BqPacks = if ($env:BEQUITE_PACKS) { $env:BEQUITE_PACKS } else { "" }
$BqAgents = if ($env:BEQUITE_AGENTS) { $env:BEQUITE_AGENTS } else { "" }
$BqWithDelegate = [bool]($env:BEQUITE_WITH_DELEGATE -and $env:BEQUITE_WITH_DELEGATE -ne "0")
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
  $Version = "v5.5.0"
  $RepoUrl = "https://github.com/xpShawky/BeQuite.git"
  $Target = (Get-Location).Path
  $Utf8NoBom = New-Object System.Text.UTF8Encoding $false

  function Section($t) { Write-Host ""; Write-Host "==> $t" -ForegroundColor Yellow }
  function Fail($t) { Write-Host ""; Write-Host "FATAL: $t" -ForegroundColor Red; Write-Host "" }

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

  try {
    # --- 3. Commands, skills, hooks ----------------------------------------
    Section "Installing commands and skills"
    New-Item -ItemType Directory -Force ".\.claude\commands", ".\.claude\skills" | Out-Null
    Get-ChildItem (Join-Path $Source ".claude\commands") -Filter "*.md" | ForEach-Object {
      if (-not $excluded.ContainsKey("commands/" + $_.Name)) { Copy-Item $_.FullName ".\.claude\commands\" -Force }
    }
    Get-ChildItem (Join-Path $Source ".claude\skills") -Directory -Filter "bequite-*" | ForEach-Object {
      if ($excluded.ContainsKey("skills/" + $_.Name)) { return }
      $dst = Join-Path ".\.claude\skills" $_.Name
      if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
      Copy-Item -Path $_.FullName -Destination $dst -Recurse -Force
    }
    if (Test-Path ".\.claude\bequite") { Remove-Item ".\.claude\bequite" -Recurse -Force }
    Copy-Item -Path (Join-Path $Source ".claude\bequite") -Destination ".\.claude\bequite" -Recurse -Force
    # files a newer version removed: move them aside, never delete
    $moved = 0
    $removedList = Join-Path $Source ".claude\bequite\REMOVED.txt"
    if (Test-Path $removedList) {
      foreach ($line in [System.IO.File]::ReadAllLines($removedList)) {
        $p = $line.Trim()
        if ($p -eq "" -or $p.StartsWith("#") -or $p.Contains("..")) { continue }
        $old = Join-Path ".\.claude" $p
        if ($p.StartsWith("hooks/")) {
          $usedBy = @(".\.claude\settings.json", ".\.claude\settings.local.json") | Where-Object { (Test-Path $_) -and ([System.IO.File]::ReadAllText((Resolve-Path $_).Path).Contains($p)) }
          if ($usedBy) { Write-Host "  kept .claude\$p : your Claude Code settings still run it (remove it from the settings, then delete the file)"; continue }
        }
        if (Test-Path $old) {
          $dst = Join-Path ".\.bequite\backups\$Stamp-removed\.claude" $p
          New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
          Move-Item $old $dst -Force
          $moved++
        }
      }
    }
    Get-ChildItem ".\.claude\skills" -Recurse -Directory -Filter "__pycache__" -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    $agentsSrc = Join-Path $Source "agents"
    if (Test-Path $agentsSrc) {
      New-Item -ItemType Directory -Force ".\.claude\agents" | Out-Null
      Copy-Item -Path (Join-Path $agentsSrc "bq-*.md") -Destination ".\.claude\agents\" -Force
    }
    $nCmd = (Get-ChildItem ".\.claude\commands" -Filter *.md).Count
    $nSkill = (Get-ChildItem ".\.claude\skills" -Directory -Filter "bequite-*").Count
    $nAgent = @(Get-ChildItem ".\.claude\agents" -Filter "bq-*.md" -ErrorAction SilentlyContinue).Count
    Write-Host "  $nCmd commands, $nSkill skills, $nAgent subagents (packs: $Packs)" -ForegroundColor Green
    if ($moved -gt 0) { Write-Host "  $moved removed command or skill file(s) moved to .bequite\backups\$Stamp-removed\" }

    $hooks = Join-Path $Source ".claude\hooks"
    if (Test-Path $hooks) {
      New-Item -ItemType Directory -Force ".\.claude\hooks" | Out-Null
      Copy-Item -Path (Join-Path $hooks "*") -Destination ".\.claude\hooks\" -Recurse -Force
      foreach ($ex in @("settings.json.example", "settings.windows.json.example")) {
        $src = Join-Path $Source ".claude\$ex"
        if (Test-Path $src) { Copy-Item $src ".\.claude\$ex" -Force }
      }
      Write-Host "  safety hooks copied but NOT active (opt-in: run /bq-hooks status)"
    }

    # --- 4. Memory scaffold (never overwrites) ------------------------------
    Section "Preparing .bequite memory"
    $hadSourceMd = Test-Path ".\.bequite\state\UPDATE_SOURCE.md"
    $added = 0
    Get-ChildItem $TplRoot -Recurse -File -Force | ForEach-Object {
      $rel = $_.FullName.Substring($TplRoot.Length).TrimStart('\', '/')
      $dst = Join-Path ".\.bequite" $rel
      if (-not (Test-Path $dst)) {
        $dir = Split-Path $dst -Parent
        if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }
        $text = [System.IO.File]::ReadAllText($_.FullName)
        $text = $text.Replace("{{VERSION}}", $Version)
        [System.IO.File]::WriteAllText((Join-Path $Target $dst), $text, $Utf8NoBom)
        $added++
      }
    }
    Write-Host "  $added files added (existing memory left untouched)"

    # the pack choice is remembered so updates install the same packs
    New-Item -ItemType Directory -Force ".\.bequite\state" | Out-Null
    $packsMd = "# BeQuite packs`n`n**Packs:** $Packs`n`nChange with: set `$env:BEQUITE_PACKS and `$env:BEQUITE_FORCE=1 before the installer line (or --packs with install-bequite.sh).`n"
    [System.IO.File]::WriteAllText((Join-Path $Target ".bequite\state\PACKS.md"), $packsMd, $Utf8NoBom)
    # the agents choice too (the file name avoids AGENTS.md: several agents read every AGENTS.md they find)
    $agentsMd = "# BeQuite agents`n`n**Agents:** $Agents`n`nChange with: set `$env:BEQUITE_AGENTS (all, or codex,cursor,...) and `$env:BEQUITE_FORCE=1 before the installer line (or --agents with install-bequite.sh).`n"
    [System.IO.File]::WriteAllText((Join-Path $Target ".bequite\state\OTHER_AGENTS.md"), $agentsMd, $Utf8NoBom)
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

    $cmdRef = Join-Path $Source "commands.md"
    if (Test-Path $cmdRef) { Copy-Item $cmdRef ".\commands.md" -Force }

    # --- 5. CLAUDE.md ---------------------------------------------------------
    Section "Updating CLAUDE.md"
    $block = [System.IO.File]::ReadAllText((Join-Path $Source "templates\CLAUDE.bequite.md")).Replace("{{VERSION}}", $Version).TrimEnd()
    $claude = Join-Path $Target "CLAUDE.md"
    $open = "<!-- BEQUITE -->"
    $close = "<!-- /BEQUITE -->"
    if (-not (Test-Path $claude)) {
      [System.IO.File]::WriteAllText($claude, "# CLAUDE.md`n`n" + $block + "`n", $Utf8NoBom)
      Write-Host "  created CLAUDE.md"
    } else {
      $cur = [System.IO.File]::ReadAllText($claude)
      $a = $cur.IndexOf($open)
      $b = $cur.IndexOf($close)
      if ($a -ge 0 -and $b -gt $a) {
        $new = $cur.Substring(0, $a) + $block + $cur.Substring($b + $close.Length)
        [System.IO.File]::WriteAllText($claude, $new, $Utf8NoBom)
        Write-Host "  refreshed the BeQuite section"
      } else {
        [System.IO.File]::WriteAllText($claude, $cur.TrimEnd() + "`n`n---`n`n" + $block + "`n", $Utf8NoBom)
        Write-Host "  appended the BeQuite section"
      }
    }

    # --- 6. Other agents (AGENTS.md + .agents\skills\) -------------------------
    # same result as .claude/bequite/bin/bq-mirror.sh, in PowerShell (bash may be missing on Windows)
    $agentsBlock = [System.IO.File]::ReadAllText((Join-Path $Source "templates\AGENTS.bequite.md")).Replace("{{VERSION}}", $Version).Replace("`r", "")
    [System.IO.File]::WriteAllText((Join-Path $Target ".claude\bequite\AGENTS.bequite.md"), $agentsBlock, $Utf8NoBom)
    if ($Agents -ne "claude") {
      Section ("Setting up other agents (" + $Agents.Substring(7) + ")")
      $mark = "<!-- generated by BeQuite bq-mirror.sh: edit the command file, not this one -->"
      $dest = Join-Path $Target ".agents\skills"
      New-Item -ItemType Directory -Force $dest | Out-Null
      $nSk = 0
      Get-ChildItem ".\.claude\skills" -Directory -Filter "bequite-*" | ForEach-Object {
        $to = Join-Path $dest $_.Name
        if (Test-Path $to) { Remove-Item $to -Recurse -Force }
        Copy-Item -Path $_.FullName -Destination $to -Recurse -Force
        $nSk++
      }
      Get-ChildItem $dest -Recurse -Directory -Filter "__pycache__" -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
      $nCs = 0; $skippedCs = @(); $removedCs = 0
      Get-ChildItem ".\.claude\commands" -Filter "*.md" | ForEach-Object {
        $name = $_.BaseName
        $dir = Join-Path $dest $name
        $skillFile = Join-Path $dir "SKILL.md"
        if ((Test-Path $skillFile) -and -not ([System.IO.File]::ReadAllText($skillFile).Contains($mark))) { $skippedCs += $name; return }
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
      Get-ChildItem $dest -Directory | ForEach-Object {
        $sf2 = Join-Path $_.FullName "SKILL.md"
        if ((Test-Path $sf2) -and [System.IO.File]::ReadAllText($sf2).Contains($mark) -and -not (Test-Path (Join-Path ".\.claude\commands" ($_.Name + ".md")))) {
          Remove-Item $_.FullName -Recurse -Force; $removedCs++
        }
      }
      $staleSk = @(Get-ChildItem $dest -Directory -Filter "bequite-*" | Where-Object { -not (Test-Path (Join-Path ".\.claude\skills" $_.Name)) } | ForEach-Object { $_.Name })
      $agentsFile = Join-Path $Target "AGENTS.md"
      $block = $agentsBlock.TrimEnd()
      if (-not (Test-Path $agentsFile)) {
        [System.IO.File]::WriteAllText($agentsFile, "# AGENTS.md`n`n" + $block + "`n", $Utf8NoBom)
        $agStatus = "created AGENTS.md"
      } else {
        $cur = [System.IO.File]::ReadAllText($agentsFile)
        $a = $cur.IndexOf("<!-- BEQUITE -->")
        $b = $cur.IndexOf("<!-- /BEQUITE -->")
        if ($a -ge 0 -and $b -gt $a) {
          [System.IO.File]::WriteAllText($agentsFile, $cur.Substring(0, $a) + $block + $cur.Substring($b + "<!-- /BEQUITE -->".Length), $Utf8NoBom)
          $agStatus = "refreshed the BeQuite block in AGENTS.md"
        } else {
          [System.IO.File]::WriteAllText($agentsFile, $cur.TrimEnd() + "`n`n---`n`n" + $block + "`n", $Utf8NoBom)
          $agStatus = "appended the BeQuite block to AGENTS.md"
        }
      }
      Write-Host "  $nSk skills copied to .agents\skills\, $nCs command skills written there (.agents\skills\<command>\SKILL.md)" -ForegroundColor Green
      Write-Host "  $agStatus"
      if ($skippedCs.Count -gt 0) { Write-Host ("  skipped (a skill of yours has the same name): " + ($skippedCs -join " ")) }
      if ($removedCs -gt 0) { Write-Host "  removed $removedCs generated command skill(s) whose command is gone" }
      if ($staleSk.Count -gt 0) { Write-Host ("  left in place (no longer in .claude\skills; delete them yourself if unused): " + ($staleSk -join " ")) }
      if ($agentList -contains "gemini") { Write-Host '  Gemini CLI reads AGENTS.md only when asked to: add  "context": {"fileName": ["AGENTS.md", "GEMINI.md"]}  to .gemini\settings.json' }
    }

    # --- 7. Delegate skills (optional) ----------------------------------------
    # amElnagdy/delegate-skills (MIT): one skill per agent command-line tool, so this session can hand it a job.
    # BeQuite uses them when installed and never copies them into the pack. A failure here never fails the install.
    $delegateFound = @("codex", "cursor-agent", "agy", "opencode", "copilot", "aider", "claude") | Where-Object { Get-Command $_ -ErrorAction SilentlyContinue }
    if ($WithDelegate) {
      Section "Delegate skills (optional)"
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
      Write-Host "  Tip: agent command-line tools found here. Re-run with `$env:BEQUITE_WITH_DELEGATE='1' to also install their delegate skills (optional, another author's code)."
    }

    # --- 8. Done --------------------------------------------------------------
    Section "BeQuite $Version installed"
    Write-Host ""
    Write-Host "  In Claude Code, start with:"
    Write-Host "    /bequite        menu: project state + next recommended commands"
    Write-Host "    /bq-help        full command reference (also commands.md)"
    Write-Host "    /bq-auto `"..`"   autonomous runner; stops only at hard gates"
    if ($Agents -ne "claude") { Write-Host "  In other agents: `$bq-auto (Codex), /bq-auto (Cursor, Antigravity), @bq-auto (OpenCode); AGENTS.md lists them all." }
    Write-Host "  Every BeQuite command first checks for a new official release and installs it (off switch: .bequite\state\UPDATE_SOURCE.md)."
    Write-Host ""
  } finally {
    if ($Tmp -and (Test-Path $Tmp)) { Remove-Item $Tmp -Recurse -Force -ErrorAction SilentlyContinue }
  }
}

Install-BeQuite -FromLocal $BqFromLocal -Force $BqForce -Packs $BqPacks -Agents $BqAgents -WithDelegate $BqWithDelegate
