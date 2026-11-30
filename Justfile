# The repository's check: workflow lint, Rust format and lint, then the tests.
[group('lint')]
check: lint-actions fmt-check clippy test

[group('lint')]
clippy:
    cargo clippy --all-targets -- -D warnings

[group('lint')]
fmt-check:
    cargo fmt --check

# Needs actionlint, zizmor and pinact from Homebrew.
[group('lint')]
lint-actions:
    actionlint
    zizmor --no-progress .github/workflows/
    pinact run --fix=false --no-api

[group('test')]
test:
    cargo test
