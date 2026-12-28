"""Check the release with Python 3.10+ and optionally compare the original Elite movie."""
import csv
import hashlib
import json
import sys
from pathlib import Path

here = Path(__file__).resolve().parent
if not __debug__:
    raise RuntimeError("Run without -O so checks are enabled")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inputs(path):
    rows = [s for s in path.read_text().splitlines() if s.startswith("|")]
    assert rows.pop(0) == "|1|........|........||"
    pairs = []
    for row in rows:
        fields = row.split("|")
        assert len(fields) == 6 and fields[:2] == ["", "0"] and fields[4:] == ["", ""]
        pads = fields[2:4]
        assert all(len(k) == 8 and all(v in (".", b) for v, b in zip(k, "RLDUTSBA")) for k in pads)
        pairs.append(pads)
    return pairs


def counts(pairs):
    pads = [pad for pair in pairs for pad in pair]
    return (sum(8 - p.count(".") for p in pads),
            sum("RL" in p or "DU" in p for p in pads),
            sum(p != "........" for p in pads),
            sum(a != b for a, b in zip(pairs, pairs[1:])))


for row in (here / "SHA256SUMS.txt").read_text().splitlines():
    digest, name = row.split("  ", 1)
    assert sha(here / name) == digest, name

movie = here / "elite-plus-3389.fm2"
result = json.loads((here / "results.json").read_text())
report = json.loads((here / "neshawk.json").read_text())
assert result["movie_sha256"] == report["sha256"] == sha(movie)
assert report["persistent"] and report["last"][:3] == [2, 4, 7]
assert [report[k] for k in ("start", "victory", "frames", "full_task")] == [40, 3428, 3389, 4218]
assert result["final_line"] == 4156
new = inputs(movie)
assert len(new) == 5389 and counts(new) == (1269, 22, 988, 434)
assert next(i for i, (a, b) in enumerate(new) if "T" in a+b) == 40
assert max(i for i, (a, b) in enumerate(new) if (a+b).strip(".")) == 3428
old = new.copy()
with (here / "changes.csv").open(newline="") as stream:
    for r in csv.DictReader(stream):
        i = int(r["frame"])
        assert old[i] == new[i] == [r["Plus_P1"], r["Plus_P2"]]
        old[i] = [r["Elite_P1"], r["Elite_P2"]]
assert sum(a != b for a, b in zip(old, new)) == 503
assert counts(old) == (1839, 26, 1232, 481)
if len(sys.argv) > 1:
    original = Path(sys.argv[1])
    assert sha(original) == result["baseline_sha256"] and inputs(original) == old
    print("All 503 changes match the original GitHub replay.")
print("Verified inputs and replay reports. 3389 frames, 1269 held button frames, 22 opposite directions.")
