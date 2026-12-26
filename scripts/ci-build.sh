#!/usr/bin/env bash
set -euo pipefail
# Retain the restored-source build for the whole Programme II line.
# The restored archive has no .git directory and takes the normal build path.
if grep -Eq '^version = "(1\.8\.[0-9]+|2\.[0-9]+\.[0-9]+)"' lakefile.toml; then
  if [[ -d .git && "${GITHUB_ACTIONS:-}" == true ]]; then
    exec python3 scripts/check-release.py --rebuild
  fi
  python3 scripts/check-release.py
fi
mkdir -p evidence
run_logged() {
  local label="$1"
  shift
  set +e
  # Keep complete output in the artifact. Limit the console to diagnostics
  # and the comparison report so the printed proof terms do not hide errors.
  "$@" > "evidence/$label.log" 2>&1
  local result=$?
  set -e
  printf '%s\t%s\n' "$label" "$result" >> evidence/exit-codes.tsv
  if (( result != 0 )); then
    grep -A 16 -E '(^error:|: error:|^✖)' "evidence/$label.log" | head -n 300 || true
    tail -n 35 "evidence/$label.log"
  elif [[ "$label" == axiom-policy ]]; then
    cat "evidence/$label.log"
  else
    echo "$label passed"
  fi
  return "$result"
}
printf '%s\n' "${GITHUB_SHA:-unknown}" > evidence/repository-commit.txt
cp lake-manifest.json evidence/committed-manifest.json
run_logged update lake update
cmp lake-manifest.json evidence/committed-manifest.json
cp lake-manifest.json evidence/lake-manifest.json
actual_mathlib=$(git -C .lake/packages/mathlib rev-parse HEAD)
printf '%s\n' "$actual_mathlib" > evidence/mathlib-revision.txt
test "$actual_mathlib" = c44e0c8ee63ca166450922a373c7409c5d26b00b
run_logged cache lake exe cache get
# Check pending modules first. Every passing run still builds the full library.
build_proofs() {
  local pending
  pending=$(python3 -c 'import csv
with open("theorem-map.csv") as f:
    for module in sorted({r["module"] for r in csv.DictReader(f)
                          if r["proof_status"] == "Pending pinned Lean build"}):
        print(module)') || return 1
  if [[ -n "$pending" ]]; then
    local -a modules
    mapfile -t modules <<< "$pending"
    lake build "${modules[@]}" || return $?
  fi
  lake build
}
run_logged build build_proofs
run_logged types-and-axioms lake env lean Audit.lean
run_logged axiom-policy python3 scripts/check-axioms.py
run_logged dependencies lake env lean scripts/Dependencies.lean
python3 scripts/check-references.py
python3 scripts/check-hierarchy.py --compiled evidence/compiled-references.json
python3 scripts/test-hierarchy.py
python3 scripts/test-aligned.py
python3 scripts/test-observation.py
python3 scripts/test-efficiency.py
python3 scripts/test-connection.py
python3 scripts/test-curvature.py
python3 scripts/test-endpoints.py
python3 scripts/test-distributed.py
python3 scripts/test-cdm.py
python3 scripts/test-relabelling.py
python3 scripts/test-remapping.py
python3 scripts/test-squeezed.py
python3 scripts/test-interpretation.py
python3 scripts/test-conventions.py
python3 scripts/test-appendix-c.py
python3 scripts/test-appendix-d.py
python3 scripts/test-appendix-e.py
python3 scripts/test-appendix-f.py
python3 scripts/test-appendix-g.py
python3 scripts/test-opening.py
python3 scripts/test-introduction.py
python3 scripts/test-scalar-modes.py
python3 scripts/test-threading.py
python3 scripts/test-reconciliation.py --compiled evidence/compiled-references.json
python3 scripts/test-reading.py
python3 scripts/test-coverage.py
python3 scripts/test-proof-order.py
python3 scripts/test-export-register.py
