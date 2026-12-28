"""Check the released controller movie and replay reports with standard Python."""
import csv,hashlib,json,subprocess,sys
from pathlib import Path
if not __debug__:
    raise RuntimeError('Run without -O so checks are enabled')
here=Path(__file__).resolve().parent
for row in (here/'SHA256SUMS.txt').read_text().splitlines():
    h,name=row.split('  ',1)
    assert hashlib.sha256((here/name).read_bytes()).hexdigest()==h,name
def samples(path):
    rows=[s for s in path.read_text().splitlines() if s.startswith('|')]
    assert rows[0]=='|1|........|........||'
    out=[]
    for row in rows[1:]:
        p=row.split('|')
        assert len(p)==6 and p[:2]==['','0'] and p[-2:]==['','']
        assert all(len(s)==8 and all(a in ('.',b)for a,b in zip(s,'RLDUTSBA'))for s in p[2:4])
        out.append(p[2:4])
    return out
m=here/'elite-3389.fm2'
u=samples(m)
assert len(u)==5389
assert next(i for i,(a,b) in enumerate(u) if 'T'in a+b)==40
assert max(i for i,(a,b)in enumerate(u)if (a+b).strip('.'))==3428
assert sum(len(x.replace('.','')) for sample in u for x in sample)==1839
assert sum('RL'in x or 'DU'in x for pair in u for x in pair)==26
s=json.loads((here/'timing.json').read_text())
assert s['movie_sha256']==hashlib.sha256(m.read_bytes()).hexdigest()
raw=json.loads((here/'neshawk.json').read_text())
assert raw['sha256']==s['movie_sha256'] and raw['start']==40
assert raw['victory']==3428 and raw['frames']==3389 and raw['full_task']==4218 and raw['persistent']
assert raw['last'][:3]==[2,4,7]
text=json.loads((here/'text-check.json').read_text())
assert text['candidate_ratnes']==text['candidate_quicknes']==[3428,3770,4218]
assert text['candidate_first_final_line']==4156
edits=list(csv.DictReader((here/'input-edits.csv').open()))
assert len(edits)==902
src=u.copy()
for r in edits:
    i=int(r['sample'])
    assert u[i]==[r['elite_P1'],r['elite_P2']]
    src[i]=[r['AIOvernight_P1'],r['AIOvernight_P2']]
if len(sys.argv)>1:
    orig=samples(Path(sys.argv[1]))
    assert src[:len(orig)]==orig and all(p==['........','........'] for p in src[len(orig):])
    print('All replacements match the supplied reference.')
else:
    assert hashlib.sha256(''.join(a+b for a,b in src).encode()).hexdigest()==s['reference_padded_button_hash']
sweep=list(csv.DictReader((here/'last-input.csv').open()))
assert len(sweep)==s['terminal_states_tested']
assert sum(int(x['pad_pairs']) for x in sweep)==s['early_finish_trials']
assert not any(int(x['reported_splits'])for x in sweep)
print('Elite checked. 3389 frames, World 8 at 3428, closing task 4 at 4218.', flush=True)
subprocess.run([sys.executable, here/'elite-plus'/'verify.py', m], check=True)
