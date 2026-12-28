# Documentation

The published documentation is available at
[https://mtouzot.github.io/pyrawg/](https://mtouzot.github.io/pyrawg/).

## Local development

The documentation is built using [Zensical](https://zensical.org/)
and [mkdocstrings](https://mkdocstrings.github.io/).

To serve the documentation locally with live reloading, run:

```bash
just docs-serve
```

The documentation will be available at
[http://localhost:8000](http://localhost:8000).

To build the documentation locally, run:

```bash
just docs-build
```

To verify that the documentation builds without warnings
or errors, run:

```bash
just docs-test
```

## Deployment

The documentation is automatically built and deployed to GitHub Pages
whenever a new GitHub release is published, following a successful
publication of the package to PyPI.

The deployment is handled by the [`deploy-docs`](https://github.com/mtouzot/pyrawg/blob/5a4cd8fd8571bc8a0654b9ceecf2d95324f41b10521840250c488354f748ac95/.github/workflows/on-release-main.yml#L30) job located in the [`release-main`](https://github.com/mtouzot/pyrawg/blob/main/.github/workflows/on-release-main.yml)
GitHub Actions workflow.

To create a new release, please visit [`Releasing a new version`](new_release.md) page.
