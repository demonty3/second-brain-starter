#!/usr/bin/env python3
"""Check the brain is well formed: every note has the right fields, every note is
in the index, every index line points at a real note, every [[link]] resolves.
Usage: validate-brain.py [brain-dir]   (default: the folder above this script)
Prints FAIL lines and exits 1 if anything is wrong; prints OK and exits 0 if not."""
import os, re, sys

here = os.path.dirname(os.path.abspath(__file__))
B = os.path.abspath(os.path.expanduser(sys.argv[1])) if len(sys.argv) > 1 else os.path.dirname(here)
KINDS = {"decisions": "decision", "learnings": "learning", "entities": "entity"}
STATUSES = {"active", "superseded", "partially-superseded", "historical"}
fails = []

index_path = os.path.join(B, "BRAIN.md")
if not os.path.isfile(index_path):
    print(f"FAIL: {index_path} missing"); sys.exit(1)
index = open(index_path, encoding="utf-8").read()

notes = {}
for folder, kind in KINDS.items():
    d = os.path.join(B, folder)
    if not os.path.isdir(d):
        fails.append(f"{folder}/ folder missing"); continue
    for f in sorted(os.listdir(d)):
        if not f.endswith(".md"):
            continue
        name = f[:-3]
        if name in notes:
            fails.append(f"{name}: the same file name exists in two folders")
        notes[name] = folder
        text = open(os.path.join(d, f), encoding="utf-8").read()
        m = re.match(r"---\n(.*?)\n---\n", text, re.S)
        if not m:
            fails.append(f"{name}: must start with a --- frontmatter block"); continue
        fm = dict(re.findall(r"^([A-Za-z-]+):[ \t]*(.*)$", m.group(1), re.M))
        if fm.get("type") != kind:
            fails.append(f"{name}: needs 'type: {kind}' (it is in {folder}/)")
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", fm.get("date", "")):
            fails.append(f"{name}: needs 'date: YYYY-MM-DD'")
        if "projects" not in fm:
            fails.append(f"{name}: needs a 'projects:' line ([] if general)")
        if "status" in fm:
            if fm["status"] not in STATUSES:
                fails.append(f"{name}: status must be one of {', '.join(sorted(STATUSES))}")
        elif kind != "learning":
            fails.append(f"{name}: needs 'status:' (required on {folder})")
        if f"[[{name}]]" not in index:
            fails.append(f"{name}: no [[{name}]] line in BRAIN.md")
        body = re.sub(r"```.*?```", "", text, flags=re.S)
        body = re.sub(r"`[^`\n]*`", "", body)
        for link in re.findall(r"\[\[([^\]|#^]+)", body):
            notes.setdefault("__links__", [])
            notes["__links__"].append((name, link.strip()))

links = notes.pop("__links__", [])
known = {n.lower() for n in notes} | {"brain"}
for name, link in links:
    if link.lower() not in known:
        fails.append(f"{name}: [[{link}]] points at no note (write it as plain text)")

section = None
for line in index.splitlines():
    if line.startswith("## "):
        section = line[3:].strip().lower()
        continue
    if section in KINDS and line.startswith("- [["):
        name = line[4:].split("]]")[0]
        if notes.get(name) != section:
            fails.append(f"BRAIN.md lists [[{name}]] under {section.title()} but {section}/{name}.md is missing")

for f in fails:
    print("FAIL:", f)
if not fails:
    size_kb = len(index.encode("utf-8")) / 1024
    print(f"OK: brain valid ({len(notes)} notes, index {size_kb:.1f} KB)")
    if size_kb > 20:
        print("NOTE: the index is past 20 KB. Recall now reads only its Rules section and searches."
              " A good moment to tidy: say \"tidy the brain\".")
sys.exit(1 if fails else 0)
