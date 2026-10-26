#!/usr/bin/env bash
set -euo pipefail
mkdir -p evidence
run_logged() {
  local label="$1"
  shift
  set +e
  "$@" 2>&1 | tee "evidence/$label.log"
  local result=${PIPESTATUS[0]}
  set -e
  printf '%s\t%s\n' "$label" "$result" >> evidence/exit-codes.tsv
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
