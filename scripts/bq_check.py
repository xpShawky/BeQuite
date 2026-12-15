#!/usr/bin/env python3
"""bq_check - BeQuite self-check. Turns written rules into failing checks.

Standard library only (no installs). Run from anywhere:
    python3 scripts/bq_check.py            # all checks
    python3 scripts/bq_check.py --list     # list checks
    python3 scripts/bq_check.py installer  # run named checks only
    python3 scripts/bq_check.py --strict   # warnings fail too (release gate)

Exit code 0 = all checks pass, 1 = at least one failure. Warn-only checks
(size budgets, skill sources) print but do not fail unless --strict.
"""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CHECKS = []
WARN_ONLY = set()  # checks that report without failing, unless --strict


def check(fn):
    CHECKS.append(fn)
    return fn


def warn_check(fn):
    WARN_ONLY.add(fn.__name__)
    return check(fn)


def rel(path):
    return os.path.relpath(path, ROOT).replace(os.sep, "/")


def read_bytes(path):
    with open(path, "rb") as f:
        return f.read()


# ---------------------------------------------------------------- installer
@check
def installer():
    """install-bequite.ps1 must be pure ASCII with no BOM (irm|iex breaks otherwise)."""
    errors = []
    ps1 = os.path.join(ROOT, "scripts", "install-bequite.ps1")
    data = read_bytes(ps1)
    if data[:3] == b"\xef\xbb\xbf":
        errors.append("scripts/install-bequite.ps1: starts with a UTF-8 BOM (breaks `irm | iex`)")
    bad = [i for i, b in enumerate(data) if b > 127]
    if bad:
        line = data[: bad[0]].count(b"\n") + 1
        errors.append("scripts/install-bequite.ps1:%d: non-ASCII byte (%d found in total)" % (line, len(bad)))
    head = data[:2000].decode("ascii", "replace").lower()
    if "[cmdletbinding()]" in head or "\nparam(" in head:
        errors.append("scripts/install-bequite.ps1: has a param()/CmdletBinding block (Invoke-Expression cannot run it)")
    import re
    for n, line in enumerate(data.decode("ascii", "replace").splitlines(), 1):
        code = line.split("#", 1)[0]
        if re.search(r"(^|[\s;{])exit(\s|$|;)", code):
            errors.append("scripts/install-bequite.ps1:%d: uses `exit` (closes the user's shell under irm|iex; use return)" % n)
    if not os.path.isdir(os.path.join(ROOT, "templates", "bequite")):
        errors.append("templates/bequite/ missing (installers copy the memory scaffold from it)")
    sh = os.path.join(ROOT, "scripts", "install-bequite.sh")
    if read_bytes(sh)[:3] == b"\xef\xbb\xbf":
        errors.append("scripts/install-bequite.sh: starts with a UTF-8 BOM")
    # the update check every command runs first: bash, ASCII, LF line endings (CRLF breaks bash), body inside main()
    upd = os.path.join(ROOT, ".claude", "bequite", "bin", "bq-update.sh")
    if not os.path.isfile(upd):
        errors.append(".claude/bequite/bin/bq-update.sh missing (step 1 of the command contract runs it)")
    else:
        data = read_bytes(upd)
        if not data.startswith(b"#!/usr/bin/env bash"):
            errors.append(".claude/bequite/bin/bq-update.sh: must start with #!/usr/bin/env bash")
        if b"\r" in data:
            errors.append(".claude/bequite/bin/bq-update.sh: has CR line endings (bash fails on them)")
        if any(b > 127 for b in data):
            errors.append(".claude/bequite/bin/bq-update.sh: non-ASCII byte")
        if b"\nmain \"$@\"\nexit 0" not in data:
            errors.append(".claude/bequite/bin/bq-update.sh: must end with main \"$@\" then exit 0 (so an update can replace the file while it runs)")
    # every shipped bash script: a bash shebang and LF line endings (bash on macOS and Linux fails on CR)
    for sh_path in glob.glob(os.path.join(ROOT, ".claude", "hooks", "*.sh")) + glob.glob(os.path.join(ROOT, ".claude", "bequite", "bin", "*.sh")) + [os.path.join(ROOT, "scripts", "install-bequite.sh")]:
        data = read_bytes(sh_path)
        if b"\r" in data:
            errors.append("%s: has CR line endings" % rel(sh_path))
        if not data.startswith(b"#!/usr/bin/env bash"):
            errors.append("%s: must start with #!/usr/bin/env bash" % rel(sh_path))
    # an installer that deletes a pack folder deletes the owner's files in it
    for f in ("install-bequite.sh", "install-bequite.ps1"):
        for n, line in enumerate(read(os.path.join(ROOT, "scripts", f)).splitlines(), 1):
            if re.search(r"rm -rf [\"']?\./|Remove-Item [\"']?\.[\\/]", line):
                errors.append("scripts/%s:%d: deletes a folder of the project (place files with bq-place rules instead)" % (f, n))
    # the plugin: valid JSON, the version equals VERSION, hooks point at shipped scripts
    import json as _json
    pj = os.path.join(ROOT, ".claude-plugin", "plugin.json")
    if os.path.isfile(pj):
        try:
            man = _json.loads(read(pj))
            for f in (".claude-plugin/marketplace.json", "hooks/hooks.json"):
                _json.loads(read(os.path.join(ROOT, f)))
            v = read(os.path.join(ROOT, "VERSION")).strip()
            if man.get("version") != v:
                errors.append(".claude-plugin/plugin.json: version %r differs from VERSION %r" % (man.get("version"), v))
            for cmd in re.findall(r"CLAUDE_PLUGIN_ROOT\}/([^\"\\]+)", read(os.path.join(ROOT, "hooks", "hooks.json"))):
                if not os.path.isfile(os.path.join(ROOT, cmd)):
                    errors.append("hooks/hooks.json: %s does not exist" % cmd)
        except ValueError as e:
            errors.append("plugin JSON does not parse: %s" % e)
    return errors


import re
import glob

CMD_DIR = os.path.join(ROOT, ".claude", "commands")
SKILL_DIR = os.path.join(ROOT, ".claude", "skills")


def commands():
    return sorted(glob.glob(os.path.join(CMD_DIR, "*.md")))


def is_deprecated(path):
    with open(path, encoding="utf-8") as f:
        head = f.read(400)
    return re.search(r"^description:\s*['\"]?Deprecated alias", head, re.M) is not None


def active_commands():
    return [p for p in commands() if not is_deprecated(p)]


def skills():
    return sorted(d for d in glob.glob(os.path.join(SKILL_DIR, "bequite-*")) if os.path.isdir(d))


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def frontmatter(text):
    if not text.startswith("---"):
        return None
    end = text.find("\n---", 3)
    return None if end < 0 else text[3:end].strip("\n")


def public_docs():
    """Markdown that ships or is published (not CHANGELOG history)."""
    out = [os.path.join(ROOT, f) for f in ("README.md", "CLAUDE.md", "commands.md", "AGENTS.md")]
    for pat in (".claude/commands/*.md", ".claude/skills/bequite-*/**/*.md", ".claude/bequite/**/*.md",
                "templates/**/*.md", "motion-library/*.md"):
        out += glob.glob(os.path.join(ROOT, pat), recursive=True)
    return [p for p in out if os.path.isfile(p)]


# ---------------------------------------------------------------- frontmatter
@check
def frontmatter_valid():
    """Every command and skill has parseable frontmatter with a description (quote values containing ': ')."""
    errors = []
    files = commands() + [os.path.join(d, "SKILL.md") for d in skills()]
    for path in files:
        if not os.path.isfile(path):
            errors.append("%s: missing" % rel(path))
            continue
        fm = frontmatter(read(path))
        if fm is None:
            errors.append("%s: no frontmatter" % rel(path))
            continue
        keys = {}
        for n, line in enumerate(fm.splitlines(), 2):
            if not line.strip() or line.startswith((" ", "\t", "#")):
                continue
            m = re.match(r"^([A-Za-z0-9_-]+):\s*(.*)$", line)
            if not m:
                errors.append("%s:%d: not a `key: value` line" % (rel(path), n))
                continue
            key, val = m.group(1), m.group(2)
            keys[key] = val
            if val[:1] in ("'", '"'):
                if len(val) < 2 or val[-1] != val[0]:
                    errors.append("%s:%d: unterminated quoted value for `%s`" % (rel(path), n, key))
            elif val[:1] in ("|", ">", "[", "{", ""):
                pass
            elif ": " in val or " #" in val or val.endswith(":"):
                errors.append("%s:%d: unquoted `%s` contains ': ' or ' #' (YAML breaks; wrap it in quotes)" % (rel(path), n, key))
        if not keys.get("description", "").strip(" '\"|>"):
            errors.append("%s: frontmatter has no description" % rel(path))
        if path.endswith("SKILL.md") and keys.get("name", "").strip("'\"") != os.path.basename(os.path.dirname(path)):
            errors.append("%s: `name` must equal the folder name" % rel(path))
    return errors


# ---------------------------------------------------------------- references
NOT_BUILT_RE = re.compile(r"not built|removed in v4|proposed|proposal only|optional proposal|may be added later|rejected|deferred|no `/bq-|parked", re.I)
REF_RE = re.compile(r"(?<![\w./-])((?:scripts|templates|motion-library|\.claude/bequite|\.claude/commands|\.claude/skills|\.github)/[\w./-]*[\w/])")


_IGNORED = {}


def git_ignored(ref):
    """True when .gitignore excludes the path: a local-only folder (like motion-library/inbox/New) never exists in a clone or in CI."""
    if ref not in _IGNORED:
        try:
            import subprocess
            r = subprocess.run(["git", "-C", ROOT, "check-ignore", "-q", "--no-index", ref], capture_output=True)
            _IGNORED[ref] = r.returncode == 0
        except OSError:
            _IGNORED[ref] = False
    return _IGNORED[ref]


@check
def references_exist():
    """Paths to repo files (docs/, scripts/, templates/, .claude/...) and /bq-* commands and bequite-* skills must exist."""
    errors = []
    cmd_names = {os.path.basename(p)[:-3] for p in commands()}
    skill_names = {os.path.basename(d) for d in skills()}
    for path in public_docs():
        r = rel(path)
        if r.startswith(".claude/bequite/docs/decisions/"):
            continue  # ADRs are immutable history; they may cite removed paths
        operational = not r.startswith(".claude/bequite/docs/")  # docs may discuss proposed/rejected names
        # a skill cites its own files relative to its folder (`scripts/watch.py` inside bequite-video-intel)
        sk = re.match(r"(\.claude/skills/bequite-[a-z0-9-]+)/", r)
        skill_root = os.path.join(ROOT, sk.group(1)) if sk else None
        text = read(path)
        in_fence = False
        for n, line in enumerate(text.splitlines(), 1):
            if line.lstrip().startswith(("```", "~~~")):
                in_fence = not in_fence
                continue
            if in_fence:
                continue  # code blocks hold examples and sample output
            if NOT_BUILT_RE.search(line):
                continue  # explicit mention of something that intentionally does not exist
            spans = [s.group(1) for s in re.finditer(r"`([^`]+)`", line)] + [s.group(1) for s in re.finditer(r"\]\(([^)\s]+)\)", line)]
            for span in spans:
              for m in REF_RE.finditer(span):
                ref = m.group(1).rstrip("./")
                nxt = span[m.end():m.end() + 2]
                if nxt[:1] in ("*", "{", "<", "-") or nxt in (".{", ".*") or any(ch in ref for ch in "<>*{}") or "..." in span or "/NNNN" in ref:
                    continue
                if skill_root and os.path.exists(os.path.join(skill_root, ref)):
                    continue
                if not os.path.exists(os.path.join(ROOT, ref)) and not git_ignored(ref):
                    errors.append("%s:%d: missing path `%s`" % (rel(path), n, ref))
            # a command cited by its file name (`bq-automation.md`) must exist, in docs too (found by the bq-verifier run, 2026-11-21)
            for m in re.finditer(r"(?<![\w/.-])(bq-[a-z0-9-]+)\.md\b", line):
                if m.group(1) not in cmd_names and not os.path.exists(os.path.join(os.path.dirname(path), m.group(0))):
                    errors.append("%s:%d: missing command file `%s`" % (rel(path), n, m.group(0)))
            if not operational:
                continue
            for m in re.finditer(r"(?<![\w/.-])/(bq-[a-z0-9-]+|bequite)\b", line):
                if m.group(1) not in cmd_names:
                    errors.append("%s:%d: unknown command `/%s`" % (rel(path), n, m.group(1)))
            for m in re.finditer(r"\bbequite-[a-z0-9-]+\b", line):
                name = m.group(0)
                if name.startswith(("bequite-installer", "bequite-update", "bequite-project", "bequite-")) and name not in skill_names:
                    if name in ("bequite-installer", "bequite-update"):
                        continue
                    if re.search(r"bequite-[a-z0-9-]+\.(md|sh|ps1|json|py)", line[m.start():m.end() + 6]):
                        continue
                    errors.append("%s:%d: unknown skill `%s`" % (rel(path), n, name))
    return errors


# ---------------------------------------------------------------- counts
@check
def counts_match():
    """'N commands' / 'N skills' claims in current docs match the filesystem."""
    errors = []
    n_cmd_files = len(commands())
    n_active = len(active_commands())
    n_skills = len(skills())
    allowed_cmd = {n_cmd_files, n_active}  # "N commands" may count all files or only active ones
    files = [os.path.join(ROOT, f) for f in ("README.md", "CLAUDE.md", "commands.md")]
    files += glob.glob(os.path.join(ROOT, "docs", "specs", "COMMAND_CATALOG.md"))
    files += glob.glob(os.path.join(ROOT, "templates", "bequite", "**", "*.md"), recursive=True)
    files += glob.glob(os.path.join(SKILL_DIR, "bequite-*", "SKILL.md"))
    for path in files:
        for n, line in enumerate(read(path).splitlines(), 1):
            low = line.lower()
            if "alpha" in low or "->" in line or "→" in line or "was " in low:
                continue
            for m in re.finditer(r"\b(\d{2,3})\s+(?:active\s+)?(?:slash\s+)?commands\b", low):
                if int(m.group(1)) not in allowed_cmd:
                    errors.append("%s:%d: says %s commands (actual %d active, %d files incl. deprecated aliases)" % (rel(path), n, m.group(1), n_active, n_cmd_files))
            for m in re.finditer(r"\b(\d{2,3})\s+(?:specialist\s+|bequite\s+)?skills\b", low):
                if int(m.group(1)) != n_skills:
                    errors.append("%s:%d: says %s skills (actual %d)" % (rel(path), n, m.group(1), n_skills))
            for m in re.finditer(r"badge/(slash_commands|skills)-(\d+)", line):
                want = n_active if m.group(1) == "slash_commands" else n_skills
                if int(m.group(2)) not in (want, n_cmd_files):
                    errors.append("%s:%d: badge says %s=%s (actual %d)" % (rel(path), n, m.group(1), m.group(2), want))
    return errors


# ---------------------------------------------------------------- version
@check
def version_consistent():
    """Both installers carry the same version, and it matches the newest released CHANGELOG section."""
    errors = []
    ps1 = re.search(r'\$Version = "(v[^"]+)"', read(os.path.join(ROOT, "scripts", "install-bequite.ps1")))
    sh = re.search(r'BEQUITE_VERSION="(v[^"]+)"', read(os.path.join(ROOT, "scripts", "install-bequite.sh")))
    if not ps1 or not sh:
        return ["could not read the version from both installers"]
    if ps1.group(1) != sh.group(1):
        errors.append("installer versions differ: ps1 %s vs sh %s" % (ps1.group(1), sh.group(1)))
    vfile = os.path.join(ROOT, "VERSION")
    if not os.path.isfile(vfile):
        errors.append("VERSION missing (the update check compares installs against it)")
    else:
        v = read(vfile).strip()
        if not re.match(r"^\d+\.\d+\.\d+([.+-][0-9A-Za-z.-]+)?$", v):
            errors.append("VERSION: %r is not a version like 4.0.0" % v)
        elif "v" + v != sh.group(1):
            errors.append("VERSION says %s but the installers' fallback says %s" % (v, sh.group(1)))
    rel_sec = re.search(r"^## \[(\d+\.\d+\.\d+[^\]]*)\]", read(os.path.join(ROOT, "CHANGELOG.md")), re.M)
    if rel_sec and "v" + rel_sec.group(1) != sh.group(1):
        errors.append("installers say %s but the newest released CHANGELOG section is [%s]" % (sh.group(1), rel_sec.group(1)))
    return errors


# ---------------------------------------------------------------- packs
@check
def packs_consistent():
    """PACKS.txt (what the installers leave out per pack) agrees with the Pack columns of COMMAND_ID_MAP.md and SKILL_REGISTRY.md."""
    errors = []
    pf = os.path.join(ROOT, ".claude", "bequite", "PACKS.txt")
    if not os.path.isfile(pf):
        return [".claude/bequite/PACKS.txt missing (the installers read it)"]
    listed = {}
    for n, line in enumerate(read(pf).splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        parts = line.split(None, 1)
        if len(parts) != 2 or parts[0] not in ("studio", "business"):
            errors.append(".claude/bequite/PACKS.txt:%d: expected '<studio|business> <path>'" % n)
            continue
        if not os.path.exists(os.path.join(ROOT, ".claude", parts[1])):
            errors.append(".claude/bequite/PACKS.txt:%d: %s does not exist" % (n, parts[1]))
        listed[parts[1]] = parts[0]
    want = {}
    for row in read(os.path.join(ROOT, "templates", "bequite", "commands", "COMMAND_ID_MAP.md")).splitlines():
        m = re.match(r"\|\s*[A-Z][0-9.]+\s*\|\s*`/(bq-[a-z0-9-]+|bequite)(?: ([a-z-]+))?`\s*\|\s*(core|studio|business)\s*\|", row)
        if m and m.group(3) != "core":
            want["bequite/playbooks/%s.md" % m.group(2) if m.group(2) else "commands/%s.md" % m.group(1)] = m.group(3)
    for row in read(os.path.join(ROOT, "templates", "bequite", "skills", "SKILL_REGISTRY.md")).splitlines():
        m = re.match(r"\|\s*`([a-z0-9-]+)`\s*\|\s*(core|studio|business)\s*\|", row)
        if m and m.group(2) != "core":
            want["skills/bequite-%s" % m.group(1)] = m.group(2)
    for k in sorted(set(want) | set(listed)):
        if want.get(k) != listed.get(k):
            errors.append("pack mismatch for %s: catalogs say %s, PACKS.txt says %s" % (k, want.get(k, "core"), listed.get(k, "core")))
    return errors


# ---------------------------------------------------------------- contract block
READ_ONLY = {"bequite"}
CONTRACT_OPEN = "<!-- bq:contract -->"
CONTRACT_CLOSE = "<!-- /bq:contract -->"
CONTRACT_BODY = (
    "> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.\n"
    "> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.\n"
    "> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.\n"
    "> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.\n"
    "> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.\n"
)
CONTRACT_BLOCK = CONTRACT_OPEN + "\n" + CONTRACT_BODY + CONTRACT_CLOSE


def action_commands():
    return [p for p in commands() if os.path.basename(p)[:-3] not in READ_ONLY and not is_deprecated(p)]


@check
def contract_block():
    """Every action command carries the standard contract block (fix: bq_check.py --fix contract)."""
    errors = []
    for path in action_commands():
        text = read(path)
        if CONTRACT_BLOCK not in text:
            errors.append("%s: missing or outdated contract block" % rel(path))
    return errors


def fix_contract():
    changed = 0
    for path in action_commands():
        text = read(path)
        if CONTRACT_BLOCK in text:
            continue
        if CONTRACT_OPEN in text and CONTRACT_CLOSE in text:
            a = text.index(CONTRACT_OPEN)
            b = text.index(CONTRACT_CLOSE) + len(CONTRACT_CLOSE)
            text = text[:a] + CONTRACT_BLOCK + text[b:]
        else:
            m = re.search(r"^# .*\n", text, re.M)
            if not m:
                print("cannot place block (no H1): " + rel(path))
                continue
            text = text[:m.end()] + "\n" + CONTRACT_BLOCK + "\n" + text[m.end():]
        with open(path, "w", encoding="utf-8", newline="") as f:
            f.write(text)
        changed += 1
    print("contract block written to %d command(s)" % changed)


# ---------------------------------------------------------------- modes and playbooks
PLAYBOOK_DIR = os.path.join(ROOT, ".claude", "bequite", "playbooks")


def door_modes():
    """{mode: command} from the `| `mode` | for | `playbook` |` rows of the command files."""
    out = {}
    for path in commands():
        for m in re.finditer(r"^\| `([a-z-]+)` \|.*\| `\.claude/bequite/playbooks/([a-z-]+)\.md` \|$", read(path), re.M):
            out.setdefault(m.group(1), []).append((os.path.basename(path)[:-3], m.group(2)))
    return out


@check
def modes_have_playbooks():
    """At most 15 commands; every playbook is the mode of exactly one command, listed in commands.md; no mention of a mode that does not exist."""
    errors = []
    if len(commands()) > 15:
        errors.append("%d commands (limit 15): add a mode with a playbook instead" % len(commands()))
    modes = door_modes()
    books = {os.path.basename(p)[:-3] for p in glob.glob(os.path.join(PLAYBOOK_DIR, "*.md"))}
    listing = read(os.path.join(ROOT, "commands.md"))
    for mode, owners in sorted(modes.items()):
        if len(owners) != 1 or owners[0][1] != mode:
            errors.append("mode `%s`: listed by %s" % (mode, owners))
        if mode not in books:
            errors.append("mode `%s` has no playbook" % mode)
        if "`/%s %s" % (owners[0][0], mode) not in listing:
            errors.append("commands.md does not list `/%s %s`" % (owners[0][0], mode))
    errors += ["playbook %s.md is not a mode of any command" % b for b in sorted(books - set(modes))]
    for path in glob.glob(os.path.join(PLAYBOOK_DIR, "*.md")):
        mode = os.path.basename(path)[:-3]
        owner = modes.get(mode, [("?", "")])[0][0]
        if not read(path).startswith("# /%s %s" % (owner, mode)):
            errors.append("%s: the title must start with `# /%s %s`" % (rel(path), owner, mode))
    return errors


# ---------------------------------------------------------------- gates
GATE_RE = re.compile(r"`([A-Z][A-Z0-9]*(?:_[A-Z0-9]+)*_(?:DONE|COMPLETE|LOCKED|APPROVED|PASS|PASSED|ASSIGNED|STARTED|ANSWERED|"
                     r"RESOLVED|SELECTED|INITIALIZED|IDENTIFIED|APPLIED|VERIFIED|IMPLEMENTED|TESTED|PREPPED|UPDATED|"
                     r"SNAPSHOT|GENERATED|DECISION|OK|REPRODUCED)|CONVERGED)`")


@check
def gates_defined():
    """Every gate a command or skill names exists in the project ledger or the per-work gates template."""
    defined = set()
    for src in (os.path.join(ROOT, "templates", "bequite", "state", "WORKFLOW_GATES.md"),
                os.path.join(ROOT, "templates", "bequite", "work", "_template", "gates.md")):
        defined |= set(GATE_RE.findall(read(src)))
    errors = []
    files = commands() + glob.glob(os.path.join(PLAYBOOK_DIR, "*.md")) + glob.glob(os.path.join(SKILL_DIR, "bequite-*", "**", "*.md"), recursive=True)
    files += [p for p in glob.glob(os.path.join(ROOT, ".claude", "bequite", "docs", "**", "*.md"), recursive=True)
              if "decisions" not in rel(p)]  # ADRs are history
    files += glob.glob(os.path.join(ROOT, "templates", "**", "*.md"), recursive=True)
    for path in files:
        for n, line in enumerate(read(path).splitlines(), 1):
            for g in GATE_RE.findall(line):
                if g not in defined:
                    errors.append("%s:%d: gate `%s` is not defined in WORKFLOW_GATES.md or work/_template/gates.md" % (rel(path), n, g))
    return errors


# ---------------------------------------------------------------- model names
MODEL_RE = re.compile(r"\b(?:Opus|Sonnet|Haiku|Fable)[ -]?\d|\bGPT-?\d|\bGemini \d|\bo[34](?:-mini)?\b(?= model)")
MODEL_ROLES = ".claude/bequite/docs/reference/MODEL_ROLES.md"


@check
def no_stale_models():
    """No versioned model names outside MODEL_ROLES.md: say strong / balanced / fast model instead."""
    errors = []
    for path in public_docs():
        r = rel(path)
        if r == MODEL_ROLES or r.startswith((".claude/bequite/docs/decisions/", "motion-library/")):
            continue  # ADRs are history; motion-library studies ads that are named after models
        for n, line in enumerate(read(path).splitlines(), 1):
            m = MODEL_RE.search(line)
            if m:
                errors.append("%s:%d: model name `%s` (use a role; the mapping lives in %s)" % (r, n, m.group(0), MODEL_ROLES))
    return errors


# ---------------------------------------------------------------- size budgets (strict mode fails on them)
BUDGETS = (("command", ".claude/commands/*.md", 200), ("playbook", ".claude/bequite/playbooks/*.md", 200), ("skill", ".claude/skills/bequite-*/SKILL.md", 150),
           ("doc", ".claude/bequite/docs/**/*.md", 250))


@warn_check
def size_budgets():
    """Commands <= 200 lines, SKILL.md <= 150, reference docs <= 250 (long material goes to references/)."""
    errors = []
    for kind, pat, limit in BUDGETS:
        for path in sorted(glob.glob(os.path.join(ROOT, pat), recursive=True)):
            if "decisions" in rel(path):
                continue
            n = len(read(path).splitlines())
            if n > limit:
                errors.append("%s: %d lines (%s budget %d)" % (rel(path), n, kind, limit))
    return errors


# ---------------------------------------------------------------- skill sources (warn until track C lands, then fail)
FRESH_DAYS = 120


@warn_check
def skill_sources():
    """Every SKILL.md has `last_verified:` (<= 120 days old) and `sources:` with at least 5 entries."""
    import datetime
    errors = []
    today = datetime.date.today()
    for d in skills():
        path = os.path.join(d, "SKILL.md")
        fm = frontmatter(read(path)) or ""
        m = re.search(r"^last_verified:\s*['\"]?(\d{4}-\d{2}-\d{2})", fm, re.M)
        if not m:
            errors.append("%s: no `last_verified:`" % rel(path))
        else:
            age = (today - datetime.date.fromisoformat(m.group(1))).days
            if age > FRESH_DAYS:
                errors.append("%s: last_verified %s is %d days old (limit %d)" % (rel(path), m.group(1), age, FRESH_DAYS))
        src = re.search(r"^sources:\s*\n((?:[ \t]+-[^\n]*\n?)+)", fm + "\n", re.M)
        count = len(re.findall(r"^[ \t]+-", src.group(1), re.M)) if src else 0
        if count < 5:
            errors.append("%s: %d sources (need 5)" % (rel(path), count))
    return errors


# ---------------------------------------------------------------- private terms (trial projects never ship)
PRIVATE_TERMS_FILE = os.path.join(ROOT, ".bequite", "state", "PRIVATE_TERMS.txt")


@check
def no_private_terms():
    """Names of the owner's trial projects and clients never appear in the pack. The terms live in a local, gitignored file (one per line); the check is skipped where that file is absent, as in CI."""
    if not os.path.isfile(PRIVATE_TERMS_FILE):
        return []
    terms = [t.strip() for t in read(PRIVATE_TERMS_FILE).splitlines() if t.strip() and not t.lstrip().startswith("#")]
    if not terms:
        return []
    pattern = re.compile(r"(?<![A-Za-z])(?:%s)(?![A-Za-z])" % "|".join(re.escape(t) for t in terms), re.I)
    files = public_docs() + [os.path.join(ROOT, "CHANGELOG.md")]
    files += glob.glob(os.path.join(ROOT, "agents", "*.md")) + glob.glob(os.path.join(ROOT, "scripts", "*"))
    files += glob.glob(os.path.join(ROOT, "evals", "**", "*.md"), recursive=True)
    errors = []
    for path in files:
        if not os.path.isfile(path) or "worktrees" in path:
            continue
        try:
            text = read(path)
        except (UnicodeDecodeError, OSError):
            continue
        for n, line in enumerate(text.splitlines(), 1):
            m = pattern.search(line)
            if m:
                errors.append("%s:%d: private term \"%s\"" % (rel(path), n, m.group(0)))
    return errors


def main(argv):
    if "--fix" in argv:
        what = [a for a in argv if not a.startswith("-")]
        if "contract" in what:
            fix_contract()
        return 0
    if "--list" in argv:
        for fn in CHECKS:
            print("%-14s %s" % (fn.__name__, (fn.__doc__ or "").strip()))
        return 0
    wanted = [a for a in argv if not a.startswith("-")]
    strict = "--strict" in argv
    verbose = "--verbose" in argv or bool(wanted)
    selected = [fn for fn in CHECKS if not wanted or fn.__name__ in wanted]
    failed = warned = 0
    for fn in selected:
        errors = fn()
        if not errors:
            print("ok    %s" % fn.__name__)
            continue
        if fn.__name__ in WARN_ONLY and not strict:
            warned += 1
            print("warn  %s (%d)" % (fn.__name__, len(errors)))
            for e in errors if verbose else errors[:3]:
                print("      - " + e)
            if not verbose and len(errors) > 3:
                print("      ... %d more (run with --verbose or name the check)" % (len(errors) - 3))
            continue
        failed += 1
        print("FAIL  %s (%d)" % (fn.__name__, len(errors)))
        for e in errors:
            print("      - " + e)
    print("\n%d/%d checks passed%s" % (len(selected) - failed - warned, len(selected),
                                       ", %d warning(s)" % warned if warned else ""))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
