#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CASE="case13_end_to_end_graduation_smoke"
DST="deliverables/book4-graduation"
KIT="${DST}/kit"
OUT="${DST}/out"

rm -rf "$DST"
mkdir -p "$DST"

# Copy truth-bytes kit inputs from casefiles
cp -R "repos/proof-first-casefiles/fixtures/input/${CASE}/kit" "$KIT"

# Render deterministic receipts (kit_index.json + manifest.sha256)
(
  cd "repos/proof-first-casefiles"
  go run ./cmd/pfcasefiles render --kit "${ROOT}/${KIT}" --out "${ROOT}/${OUT}"
)

echo "OK: rendered graduation kit receipts:"
ls -la "$OUT"
