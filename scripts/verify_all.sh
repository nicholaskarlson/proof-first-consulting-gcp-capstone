#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

ts="$(date +%Y%m%d-%H%M%S)"
log="notes/logs/verify_all-${ts}.log"

{
  echo "== verify_all =="
  echo "when: $(date -Is)"
  echo "pwd:  $(pwd)"
  echo ""

  for r in proof-first-event-contracts proof-first-deploy-gcp proof-first-backfills-gcp proof-first-casefiles finance-pipeline-gcp; do
    echo "---- $r: make verify ----"
    ( cd "repos/$r" && make verify )
    echo ""
  done
} |& tee "$log"

echo "OK: witness log at $log"
