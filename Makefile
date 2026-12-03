.PHONY: check lint test test-release

check: lint test test-release

lint:
	cargo fmt -- --check
	cargo clippy --locked --all-targets -- -D warnings

test:
	cargo test --locked --all-targets

test-release:
	python3 -m unittest discover -s tests -p test_release.py
