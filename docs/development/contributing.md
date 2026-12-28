# Contributing to `pyrawg`

Contributions are welcome, and they are greatly appreciated!
Every little bit helps, and credit will always be given.

You can contribute in many ways:

## Types of Contributions

### Report Bugs

Report bugs at [https://github.com/mtouzot/pyrawg/issues](https://github.com/mtouzot/pyrawg/issues)

If you are reporting a bug, please include:

- Your operating system name and version.
- Any details about your local setup that might be helpful in troubleshooting.
- Detailed steps to reproduce the bug.

### Fix Bugs

Look through the GitHub issues for bugs.
Anything tagged with "bug" and "help wanted" is open to whoever wants to implement a fix for it.

### Implement Features

Look through the GitHub issues for features.
Anything tagged with "enhancement" and "help wanted" is open to whoever wants to implement it.

### Write Documentation

pyrawg could always use more documentation, whether as part of the official docs, in docstrings, or even on the web in blog posts, articles, and such.

### Submit Feedback

The best way to send feedback is to file an issue at [https://github.com/mtouzot/pyrawg/issues](https://github.com/mtouzot/pyrawg/issues).

If you are proposing a new feature:

- Explain in detail how it would work.
- Keep the scope as narrow as possible, to make it easier to implement.
- Remember that this is a volunteer-driven project, and that contributions
  are welcome :)

## Get Started!

Ready to contribute? Here's how to set up `pyrawg` for local development.
Please note this documentation assumes you already have `uv` and `Git` installed and ready to go.

1. Fork the `pyrawg` repo on GitHub.

2. Clone your fork locally:

   ```bash
   cd <directory_in_which_repo_should_be_created>
   git clone git@github.com:YOUR_NAME/pyrawg.git
   ```

3. Navigate into the project directory and install [`Just`](https://just.systems/) if it is not already available:

   ```bash
   cd pyrawg
   uv tool install rust-just
   ```

   If your shell cannot find `just`, run `uv tool update-shell` and restart your terminal.

4. Install the project dependencies and Git hooks with `prek` to run linters and formatters at commit time:

   ```bash
   just install
   ```

   This command sets up the virtual environment with `uv` and installs the hooks.
   You do not need to activate the environment manually.

5. Create a branch for local development:

   ```bash
   git switch -c name-of-your-bugfix-or-feature
   ```

   Now you can make your changes locally.

6. Don't forget to add test cases for your added functionality to the `tests` directory.

7. When you're done making changes, run the following command to
   verify lockfile consistency, formatting, linting, static types,
   dependencies, and unit tests:

   ```bash
   just check
   ```

   To automatically fix formatting and linting issues before
   running all checks:

   ```bash
   just qa
   ```

8. Generate code coverage reports to ensure that your changes
   are adequately tested:

   ```bash
   just coverage
   ```

   Coverage reports are available in the terminal, HTML
   (`htmlcov/index.html`), and XML (`coverage.xml`).

9. Before opening a pull request, ensure compatibility with all
   supported Python versions:

   ```bash
   just testall
   ```

   This command runs the test suite in isolated environments for
   each supported Python version.

   You can install all supported Python versions beforehand using:

   ```bash
   just python-install
   ```

   Otherwise, `uv` will automatically download missing Python
   versions when available.

10. Commit your changes and push your branch to GitHub:

    ```bash
    git add .
    git diff --cached
    uv run cz commit
    git push -u origin HEAD
    ```

11. Submit a pull request through the GitHub website.

## Pull Request Guidelines

Before you submit a pull request, check that it meets these guidelines:

1. The pull request should include tests.

2. If the pull request adds functionality, the docs should be updated.
   Put your new functionality into a function with a docstring, and add the feature to the list in `README.md`.
