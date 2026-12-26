"""Require an axiom report for each exported pilot theorem; reject extra axioms."""
from pathlib import Path
import re,json
import csv
from export_register import reports, inputs
names=[n for p in Path('CMBLean').glob('*.lean')
       for n in re.findall(r'^theorem\s+(\w+)',p.read_text(),re.M)]
exports={'CMBLean.'+n for n in names}
audit=re.findall(r'^#print axioms (\S+)',Path('Audit.lean').read_text(),re.M)
with Path('theorem-map.csv').open() as f:
 mapped=[r['theorem_name'] for r in csv.DictReader(f)]
if len(names)!=len(exports) or len(audit)!=len(exports) or len(mapped)!=len(exports):
 raise SystemExit('Duplicate or missing theorem entries')
if exports!=set(audit) or exports!=set(mapped):
 raise SystemExit('Source, audit and theorem-map exports disagree')
text=Path('evidence/types-and-axioms.log').read_text()
allowed={'propext','Classical.choice','Quot.sound'}
report={}
for short in names:
 name='CMBLean.'+short
 # Lean may wrap the dependency list over several lines.
 match=re.search(re.escape(name)+r"'?\s+depends on axioms:\s*\[([^\]]*)\]",text)
 empty=re.search(re.escape(name)+r"'?\s+does not depend on any axioms",text)
 if match:
  found={x.strip() for x in match.group(1).split(',') if x.strip()}
 elif empty:
  found=set()
 else:raise SystemExit('Missing axiom report: '+name)
 if found-allowed:raise SystemExit('Rejected axioms for '+name+': '+str(found-allowed))
 report[name]=sorted(found)
# Project-source scan is supplementary; actual transitive reports above are required.
for p in [Path('CMBLean.lean'),Path('Audit.lean'),*Path('CMBLean').glob('*.lean')]:
 if re.search(r'\b(sorry|admit|native_decide|axiom)\b',p.read_text()):
  raise SystemExit('Review prohibited token in '+str(p))
Path('evidence/axioms.json').write_text(json.dumps(report,indent=2)+'\n')
print('PASS: all exported theorem axiom reports present and within the foundational allowlist.')
print('This does not establish manuscript fidelity or complete claim coverage.')

# Separate the type from the proof at the outer ':='. A local let in a
# long statement can also end with ':=' followed by an indented continuation.
printed = {m[1]: m[0].rsplit(' :=', 1)[0] for m in re.finditer(
    r'^theorem (CMBLean\.\w+).*? :=\n(?=\S)', text, re.M | re.S)}
if set(printed) != exports:
    raise SystemExit('Printed types missing or unexpected: ' + str(set(printed) ^ exports))
Path('evidence/exported-types.json').write_text(
    json.dumps(printed, indent=2, ensure_ascii=False) + '\n')

# Compare against the accepted checkpoint, without rewriting its files.
baseline = Path('evidence/sky-observation')
old = json.loads((baseline / 'exported-types.json').read_text())
old_ax = json.loads((baseline / 'axioms.json').read_text())
if set(old) != set(old_ax):
    raise SystemExit('Inconsistent baseline')
changed = [n for n in old if old[n].split() != printed.get(n, '').split()]
changed_ax = [n for n in old_ax if old_ax[n] != report.get(n)]
print('Baseline:', baseline, 'previous:', len(old), 'current:', len(printed))
if changed or changed_ax:
    raise SystemExit(f'Changed types: {changed}. Changed axiom sets: {changed_ax}')
reports(inputs()[0], printed, report)
print('PASS: all earlier printed types and axiom sets agree.')
for n in printed:
    if n not in old:
        print('New export:', json.dumps([n, printed[n], report[n]], ensure_ascii=False))
