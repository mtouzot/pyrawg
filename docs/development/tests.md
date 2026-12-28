# Running tests

Run the test suite using the default Python version:

```bash
just test
```

Run the test suite using a specific Python version:

```bash
just python=3.13 test
```

Run the test suite against all supported Python versions:

```bash
just testall
```

To install all supported Python versions beforehand, run:

```bash
just python-install
```

Each Python version is tested in an isolated virtual environment
to preserve your local development environment.

# Code coverage

Generate code coverage reports:

```bash
just coverage
```

Coverage reports are available in the following formats:

- **Terminal** — Coverage summary and missing lines.
- **HTML** — Interactive report available at `htmlcov/index.html`.
- **XML** — Machine-readable report available at `coverage.xml`.

Coverage settings are defined in `pyproject.toml`.
Additional coverage requirements and pull request status checks
are configured in `codecov.yaml`.
