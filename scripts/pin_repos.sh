#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

mkdir -p notes
OUT="notes/repo_pins.txt"
: > "$OUT"

for r in proof-first-casefiles proof-first-event-contracts proof-first-deploy-gcp proof-first-backfills-gcp finance-pipeline-gcp; do
  echo "== $r ==" >> "$OUT"
  (
    cd "repos/$r"
    echo "branch_or_detached: $(git rev-parse --abbrev-ref HEAD)" >> "$OUT"
    echo "commit: $(git rev-parse HEAD)" >> "$OUT"
    echo "tags: $(git tag --points-at HEAD | tr '\n' ' ')" >> "$OUT"
    echo "" >> "$OUT"
  )
done

echo "Wrote $OUT"
