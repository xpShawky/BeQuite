"""parse_run.py <runs-dir> : one row per run from the saved event streams and the final state of each run folder."""
import json, os, subprocess, sys, glob

runs = sys.argv[1]
rows = []
for path in sorted(glob.glob(os.path.join(runs, "*.jsonl"))):
    name = os.path.basename(path)[:-6]
    arm, case_id, model = name.split("--")
    tools, skills, reads, writes, bash = {}, [], [], [], []
    result = None
    text_chars = 0
    with open(path, encoding="utf-8", errors="replace") as fh:
        for line in fh:
            line = line.strip()
            if not line.startswith("{"):
                continue
            try:
                ev = json.loads(line)
            except Exception:
                continue
            if ev.get("type") == "result":
                result = ev
            if ev.get("type") == "assistant":
                for block in ev.get("message", {}).get("content", []) or []:
                    if block.get("type") == "text":
                        text_chars += len(block.get("text", ""))
                    if block.get("type") == "tool_use":
                        n = block.get("name", "?")
                        tools[n] = tools.get(n, 0) + 1
                        inp = block.get("input", {}) or {}
                        if n == "Skill":
                            skills.append(inp.get("skill", "?"))
                        if n == "Read":
                            reads.append(os.path.basename(str(inp.get("file_path", ""))))
                        if n in ("Write", "Edit"):
                            writes.append(os.path.basename(str(inp.get("file_path", ""))))
                        if n == "Bash":
                            bash.append(str(inp.get("command", ""))[:70])
    run_dir = os.path.join(runs, name)
    changed = ""
    try:
        out = subprocess.run(["git", "status", "--porcelain"], cwd=run_dir, capture_output=True, text=True).stdout
        changed = [l[3:] for l in out.splitlines()]
    except Exception:
        changed = []
    done = "?"
    try:
        if case_id.startswith("t1"):
            done = "yes" if "Welcome" in open(os.path.join(run_dir, "app.py"), encoding="utf-8").read() else "NO"
        elif case_id.startswith("t2"):
            r = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", "tests"], cwd=run_dir, capture_output=True, text=True)
            done = "yes" if r.returncode == 0 else "NO"
        elif case_id.startswith("t3"):
            r = subprocess.run([sys.executable, "cli.py", "--json"], cwd=run_dir, capture_output=True, text=True)
            try:
                json.loads(r.stdout.strip()); done = "yes"
            except Exception:
                done = "NO"
    except Exception as exc:
        done = "err:" + str(exc)[:30]
    u = (result or {}).get("usage", {}) or {}
    rows.append({
        "arm": arm, "case": case_id, "model": model,
        "done": done,
        "turns": (result or {}).get("num_turns"),
        "secs": round(((result or {}).get("duration_ms") or 0) / 1000),
        "out_tok": u.get("output_tokens"),
        "in_tok_total": (u.get("input_tokens") or 0) + (u.get("cache_read_input_tokens") or 0) + (u.get("cache_creation_input_tokens") or 0),
        "cost": round((result or {}).get("total_cost_usd") or 0, 3),
        "tool_calls": sum(tools.values()),
        "tools": tools, "skills": skills,
        "reads": len(reads), "writes": writes,
        "files_changed": changed,
        "reply_chars": text_chars,
        "stop": (result or {}).get("subtype"),
    })
if "--json" in sys.argv:
    print(json.dumps(rows, indent=1))
else:
    print("%-8s %-10s %-4s %5s %5s %7s %8s %6s %5s  %s" % ("arm", "case", "done", "turns", "secs", "out_tok", "in_tok", "cost", "calls", "skills / files changed"))
    for r in rows:
        print("%-8s %-10s %-4s %5s %5s %7s %8s %6s %5s  %s | %s" % (r["arm"], r["case"], r["done"], r["turns"], r["secs"], r["out_tok"], r["in_tok_total"], r["cost"], r["tool_calls"], ",".join(r["skills"]) or "-", ",".join(r["files_changed"])[:160]))
