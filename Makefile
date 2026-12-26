.PHONY: check lint test test-release msrv

# Python interpreter for the release script tests (CI on Windows has only `python`).
PYTHON ?= python3

# Minimum supported Rust version, read from Cargo.toml.
MSRV := $(shell sed -n 's/^rust-version = "\(.*\)"/\1/p' Cargo.toml)

check: lint test test-release

lint:
	cargo fmt -- --check
	cargo clippy --locked --all-targets -- -D warnings

test:
	cargo test --locked --all-targets

test-release:
	$(PYTHON) -m unittest discover -s tests -p test_release.py

# Check that the crate builds with the declared minimum supported Rust version.
msrv:
	cargo +$(MSRV) check --locked --all-targets
