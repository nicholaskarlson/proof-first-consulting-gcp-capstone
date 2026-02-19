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

## Quickstart (local proof gate)

```bash
make pins
make verify
make graduation
```

- `make pins` writes `notes/repo_pins.txt` (exact suite commits).
- `make verify` runs each repo’s proof gate and writes a timestamped log under `notes/logs/` (ignored by git).
- `make graduation` renders and ships the Book 4 graduation truth-bytes under `deliverables/book4-graduation/`.

## Tags

- `capstone-v1` — suite pinned + graduation truth-bytes shipped.

## License

MIT — see `LICENSE`.
