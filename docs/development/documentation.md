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

To preview the version selector, run:

```bash
just docs-versions
```

This serves two local preview versions at
[http://localhost:8000](http://localhost:8000), without live reloading.
Press `Ctrl+C` to stop the server and delete the preview branch.

## Versioning and deployment

The documentation is versioned with [mike](https://github.com/squidfunk/mike)
and published to GitHub Pages from the `gh-pages` branch.

| Trigger                  | Published version           | Workflow |
|--------------------------|-----------------------------|----------|
| GitHub release published | `X.Y.Z`, aliased as `latest`  | [`on-release-main.yml`](https://github.com/mtouzot/pyrawg/blob/main/.github/workflows/on-release-main.yml) |
| Push to `dev`            | `dev`                       | [`on-dev-push.yml`](https://github.com/mtouzot/pyrawg/blob/main/.github/workflows/on-dev-push.yml) |

Release documentation is deployed only after the package has been
successfully published to PyPI. The site root redirects to `latest`,
or to `dev` as long as no release exists.

To create a new release, see [Releasing a new version](new_release.md).
