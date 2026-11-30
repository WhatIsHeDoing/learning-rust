# The repository's check: workflow lint, then the tests.
[group('lint')]
check: lint-actions test

# Needs actionlint, zizmor and pinact from Homebrew.
[group('lint')]
lint-actions:
    actionlint
    zizmor --no-progress .github/workflows/
    pinact run --fix=false --no-api

[group('test')]
test:
    cargo test
