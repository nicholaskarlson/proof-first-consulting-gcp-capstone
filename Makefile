.PHONY: verify pins graduation

pins:
	./scripts/pin_repos.sh

graduation:
	./scripts/render_book4_graduation.sh

verify:
	./scripts/verify_all.sh
