#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/notes"

OUT="$ROOT/notes/repo_pins.txt"
: > "$OUT"

for r in proof-first-casefiles proof-first-event-contracts proof-first-deploy-gcp proof-first-backfills-gcp finance-pipeline-gcp; do
  (
    echo "== $r =="
    cd "$ROOT/repos/$r"
    echo "branch_or_detached: $(git rev-parse --abbrev-ref HEAD)"
    echo "commit: $(git rev-parse HEAD)"
    echo "tags: $(git tag --points-at HEAD | tr '\n' ' ')"
    echo
  ) >> "$OUT"
done

echo "Wrote $OUT"
