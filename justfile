# pyrawg — development tasks for Linux and macOS
set positional-arguments

python := "3.11"
python_versions := "3.11 3.12 3.13 3.14 3.15"
run := "uv run --locked --python=" + python

# Show available commands
@list:
    "{{just_executable()}}" --list

alias help := list
alias pytest := test
alias qa := fix-and-check
alias ci := check
alias docs := docs-serve

# Install all supported Python versions
python-install:
    uv python install {{python_versions}}

# List installed Python versions
python-list:
    uv python list --only-installed

# Show the selected Python version
python-version:
    {{run}} python --version

# Install dependencies and prepare Git hooks
install:
    uv sync --locked --python={{python}}
    {{run}} prek install --install-hooks

# Upgrade the lockfile and sync the development environment
update:
    uv lock --upgrade
    uv sync --locked --python={{python}}

# Check that uv.lock matches pyproject.toml
lock-check:
    uv lock --check

# Run all configured Git hooks (some hooks may modify files)
hooks:
    {{run}} prek run --all-files

# Format Python files
format:
    {{run}} ruff format .

# Apply safe lint fixes, then format the result
fix:
    {{run}} ruff check --fix .
    {{run}} ruff format .

# Verify formatting and lint rules without applying fixes
lint:
    {{run}} ruff format --check .
    {{run}} ruff check --no-fix .

# Check static types
typecheck:
    {{run}} ty check .

# Detect missing, unused and misplaced dependencies
deps:
    {{run}} deptry src

# Check the lockfile, code quality, dependencies and tests
check: lock-check lint typecheck deps test

# Apply fixes, then run all local checks
fix-and-check: fix check

# Include strict docs and distribution checks in CI
ci-full: check docs-test check-build

# Run pytest with optional arguments
test *ARGS:
    {{run}} python -m pytest "$@"

# Enter the debugger on failure and stop after ten failures
pdb *ARGS:
    {{run}} python -m pytest --pdb --maxfail=10 "$@"

# Run pytest on each supported Python version, stopping at the first failure
testall *ARGS:
    for version in {{python_versions}}; do \
        echo "Testing with Python $version"; \
        uv run --isolated --locked --python="$version" python -m pytest "$@" || exit $?; \
    done

# Generate terminal, HTML and XML coverage reports
coverage *ARGS:
    {{run}} coverage erase
    {{run}} coverage run -m pytest "$@"
    if ls .coverage.* >/dev/null 2>&1; then {{run}} coverage combine; fi
    {{run}} coverage report -m
    {{run}} coverage html
    {{run}} coverage xml -o coverage.xml

# Serve documentation locally without stopping other processes
docs-serve *ARGS:
    {{run}} --group docs zensical serve "$@"

# Build the documentation from a clean cache
docs-build:
    {{run}} --group docs zensical build --clean

# Fail on documentation warnings or errors
docs-test:
    {{run}} --group docs zensical build --clean --strict

# Build two local versions, serve them, then delete the preview branch
docs-versions *ARGS:
    {{run}} --group docs mike deploy --branch mike-preview --update-aliases 0.0 latest
    {{run}} --group docs mike deploy --branch mike-preview dev
    {{run}} --group docs mike set-default --branch mike-preview latest
    trap 'git branch -D mike-preview' EXIT; trap 'exit 0' INT; {{run}} --group docs mike serve --branch mike-preview "$@"

# Build a fresh source distribution and wheel
build: clean-build
    uv build --python={{python}}

# Validate both distributions without uploading them
check-build: build
    uvx twine check --strict dist/*.whl dist/*.tar.gz

# Upload existing distributions to PyPI
publish:
    uvx twine upload --repository-url https://upload.pypi.org/legacy/ dist/*.whl dist/*.tar.gz

# Build, validate and publish to PyPI
build-and-publish: check-build publish

# Remove generated build, Python, test and coverage artifacts
clean: clean-build clean-pyc clean-test

# Remove local build artifacts
clean-build:
    rm -rf -- build dist .eggs ./*.egg-info src/*.egg-info ./*.egg

# Remove bytecode while preserving virtual environments and Git metadata
clean-pyc:
    find . \
        -type d \( -name .git -o -name .venv -o -name .venvs -o -name venv -o -name .tox -o -name .nox \) -prune \
        -o -type d -name __pycache__ -prune -exec rm -rf -- {} + \
        -o -type f \( -name '*.pyc' -o -name '*.pyo' \) -exec rm -f -- {} +

# Remove test and coverage artifacts
clean-test:
    rm -rf -- htmlcov .pytest_cache
    rm -f -- .coverage .coverage.* coverage.xml
