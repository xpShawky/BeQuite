#!/usr/bin/env python3
"""Write .claude/bequite/baseline.txt: the sha256 (CR ignored) of every file the releases BEFORE the install
manifest put into a project, so the first manifest-aware update can tell an untouched file from an edited one.
Those releases are frozen, so this is run once; later versions record their own manifest at install.
    python3 scripts/build_baseline.py
"""
import hashlib
import io
import os
import shutil
import subprocess
import tarfile
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAGS = ["v5.0.0", "v5.5.0", "v5.5.1", "v6.0.0"]


def block(text):
    out, on = [], False
    for line in text.split("\n"):
        on = on or line.rstrip() == "<!-- BEQUITE -->"
        if on:
            out.append(line)
        if on and line.rstrip() == "<!-- /BEQUITE -->":
            return "\n".join(out) + "\n"
    return ""


lines = set()
for tag in TAGS:
    tar = tarfile.open(fileobj=io.BytesIO(subprocess.run(["git", "-C", ROOT, "-c", "core.autocrlf=false", "archive", tag],
                                                         capture_output=True, check=True).stdout))
    for m in tar.getmembers():
        if not m.isfile():
            continue
        p, dst = m.name, None
        data = tar.extractfile(m).read().replace(b"\r", b"")
        if p.startswith((".claude/commands/", ".claude/skills/bequite-", ".claude/bequite/", ".claude/hooks/")) or p in (
                "commands.md", ".claude/settings.json.example", ".claude/settings.windows.json.example"):
            dst = p
        elif p.startswith("agents/bq-"):
            dst = ".claude/" + p
        elif p.startswith("templates/bequite/"):
            dst, data = ".bequite/" + p[len("templates/bequite/"):], data.replace(b"{{VERSION}}", tag.encode())
        elif p in ("templates/CLAUDE.bequite.md", "templates/AGENTS.bequite.md"):
            name = os.path.basename(p).split(".")[0] + ".md"
            data = data.replace(b"{{VERSION}}", tag.encode())
            if name == "AGENTS.md":
                lines.add("%s  .claude/bequite/AGENTS.bequite.md" % hashlib.sha256(data).hexdigest())
            dst, data = name + "#block", block(data.decode("utf-8")).encode("utf-8")
        if dst:
            lines.add("%s  %s" % (hashlib.sha256(data).hexdigest(), dst))
    # the pointer skills that release's own bq-mirror.sh generated
    tmp = tempfile.mkdtemp()
    tar.extractall(tmp, members=[m for m in tar.getmembers() if m.name.startswith((".claude/commands", ".claude/skills", ".claude/bequite"))], filter="data")
    if os.path.isfile(os.path.join(tmp, ".claude/bequite/bin/bq-mirror.sh")):
        shutil.copy(os.path.join(ROOT, "templates", "AGENTS.bequite.md"), os.path.join(tmp, ".claude/bequite/AGENTS.bequite.md"))
        subprocess.run([shutil.which("bash"), ".claude/bequite/bin/bq-mirror.sh", "--agents", "codex"], cwd=tmp, check=True, capture_output=True)
        base = os.path.join(tmp, ".agents", "skills")
        for name in os.listdir(base):
            if not name.startswith("bequite-"):
                with open(os.path.join(base, name, "SKILL.md"), "rb") as f:
                    lines.add("%s  .agents/skills/%s/SKILL.md" % (hashlib.sha256(f.read().replace(b"\r", b"")).hexdigest(), name))
    shutil.rmtree(tmp)
out = os.path.join(ROOT, ".claude", "bequite", "baseline.txt")
with open(out, "w", encoding="utf-8", newline="\n") as f:
    f.write("# Hashes of the pack files in releases that had no install manifest (written by scripts/build_baseline.py).\n")
    f.write("# versions: %s\n" % " ".join(TAGS))
    f.write("\n".join(sorted(lines, key=lambda x: x[66:])) + "\n")
print(len(lines), "lines,", os.path.getsize(out) // 1024, "KB")
