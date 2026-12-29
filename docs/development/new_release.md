# Releasing a new version

Koppaïdex follows [Semantic Versioning](https://semver.org/)
and the [Conventional Commits](https://www.conventionalcommits.org/)
specification.

## 1. Configure PyPI publishing

If the release workflow uses token-based authentication:

1. Create an API token in your [PyPI account](https://pypi.org/manage/account/).
2. Open the repository's [GitHub Actions secrets](https://github.com/mtouzot/pyrawg/settings/secrets/actions/new).
3. Add a new repository secret named `PYPI_TOKEN`.
4. Paste the API token into the secret value and save it.

Alternatively, configure
[PyPI Trusted Publishing](https://docs.pypi.org/trusted-publishers/)
to publish packages without storing long-lived API tokens.

## 2. Validate the release

Before creating a new release, ensure that all quality checks,
tests, documentation, and package validation checks pass:

```bash
just ci-full
just testall
just coverage
```

## 3. Build the package

Build the source distribution and wheel:

```bash
just build
```

To build and validate both distributions using Twine, run:

```bash
just check-build
```

The generated distributions are available in the `dist/` directory.

## 4. Create a GitHub release

1. Ensure that the project version in `pyproject.toml` is up to date.
2. Open the [GitHub release page](https://github.com/mtouzot/pyrawg/releases/new).
3. Create a new tag following the `vMAJOR.MINOR.PATCH` format.
4. Select the target branch or commit.
5. Generate or write the release notes.
6. Publish the release.

Example release tags:

- `v0.1.0`
- `v0.1.1`
- `v1.0.0`

If automated publishing is configured, the release workflow
will build and publish the package to PyPI.

## 5. Manual publishing

If automated publishing is unavailable, you can build,
validate, and upload the package manually using:

```bash
just build-and-publish
```

Alternatively, publish previously built distributions:

```bash
just publish
```

Make sure that your local PyPI credentials are configured
before publishing manually.
