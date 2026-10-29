"""Require an axiom report for each exported pilot theorem; reject extra axioms."""
from pathlib import Path
import re,json
import csv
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
