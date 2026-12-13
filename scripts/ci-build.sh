#!/usr/bin/env bash
set -euo pipefail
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
run_logged build lake build
run_logged types-and-axioms lake env lean Audit.lean
run_logged axiom-policy python3 scripts/check-axioms.py
