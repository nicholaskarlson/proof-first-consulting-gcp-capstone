# proof-first-consulting-gcp-capstone

Portfolio wrapper repo for the Proof-First suite.

This is intentionally **not** a monorepo rewrite:
- `repos/` holds clones of the suite (nested .git ignored)
- `deliverables/` holds deterministic “truth bytes” you can ship
- `ops/` holds env templates, runbooks, and infra notes
- `scripts/` holds copy/paste regeneration scripts
- `notes/` holds logs, pins, and a tiny changelog

Start here (names-only review):
- `deliverables/book4-graduation/out/kit_index.json`
- `deliverables/book4-graduation/out/manifest.sha256`

Core idea: run proof gates, then package deterministic receipts as a graduation kit.
