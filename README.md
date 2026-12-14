# typst-repository-template

[![Typst Version](https://img.shields.io/badge/typst-0.12%20%7C%200.13%20%7C%200.14%20%7C%200.15-239DAD.svg?style=flat&logo=typst&logoColor=white)](https://typst.app/)
[![styled with typstyle](https://img.shields.io/badge/styled_with-typstyle-024a51.svg?style=flat)](https://github.com/typstyle-rs/typstyle)
[![prek](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/j178/prek/master/docs/assets/badge-v0.json)](https://github.com/j178/prek)

This is a template repository for Typst projects.

## Typst Package Setup

To develop a Typst package from this template, add a package manifest (`typst.toml`) to the repository root.
See [Writing a package manifest](https://github.com/typst/packages/blob/main/docs/manifest.md) for its format.
List the package's entrypoint, or a file that imports it, in `TYPST_TARGET_FILES`
so that the CI compiles the package (see [CI Setup](#ci-setup)).
If you set the minimum compiler version, choose one that the CI checks, as listed in the Typst version badge.

To have the [version bumping](#version-bumping-by-labels) update the manifest's version as well, add the following to `.bumpversion.toml`:

```toml
[[tool.bumpversion.files]]
filename = "typst.toml"
search = 'version = "{current_version}"'
replace = 'version = "{new_version}"'
```

## GitHub Actions Permissions Setup

The version-bump workflow creates pull requests, which requires the following setting to be enabled:

1. Go to the **Settings** tab of your repository.
2. On the left-hand menu, select **Actions/General**.
3. Under the **Workflow permissions** section, enable **`Allow GitHub Actions to create and approve pull requests`**.
4. Save the changes.

## CI Setup

The CI workflow compiles the main Typst source files.
You can specify their paths as a space-separated list in the `TYPST_TARGET_FILES` variable of [`ci.yaml`](.github/workflows/ci.yaml):

```yaml
env:
  TYPST_TARGET_FILES: main.typ another.typ
```

## Required Status Check

The CI workflow ends with a `Check CI results` job, which fails if any other job in the workflow failed or was cancelled.
Require this single check in a branch ruleset for the default branch instead of listing each CI job.

When you add a job to `.github/workflows/ci.yaml`, also add it to the `needs` of `check-ci-results`.
Otherwise, the new job does not block merging when it fails.

If you squash-merge pull requests with the pull request title as the commit message,
also require the `Lint pull request title` check.

## Pre-commit Hooks Setup

This template recommends using [`prek`](https://prek.j178.dev) (a faster, drop-in alternative to [`pre-commit`](https://pre-commit.com)).

Install `prek` by following its [installation guide](https://prek.j178.dev/installation/), then install the hooks:

```sh
prek install
```

If you prefer `pre-commit`, [install it](https://pre-commit.com/#install) and run:

```sh
pre-commit install
```

The hook types to install are set by `default_install_hook_types` in `.pre-commit-config.yaml`.

## Commit Message Linting with Commitizen

This template repository enforces [Conventional Commits](https://www.conventionalcommits.org) in pre-commit hooks and CI,
so your commit messages must follow that format.

You can maintain Conventional Commits manually, but automation tools such as Commitizen or cz-git can help.
Any tool is fine, but this repository uses [commitizen-tools/commitizen](https://github.com/commitizen-tools/commitizen)
for checks, so it is recommended.

Install Commitizen:

```sh
uv tool install commitizen
```

Use Commitizen instead of `git commit`:

```sh
cz commit
```

For more details, see [Commitizen documentation](https://commitizen-tools.github.io/commitizen).

## Version Bumping by Labels

This repository is configured to automatically bump the version
when a pull request is merged with one of the following labels:

- `update::major`
- `update::minor`
- `update::patch`

Simply add one of these labels to your pull request before merging.
A new pull request for the version bump will be automatically created.

The version number is managed via the `.bumpversion.toml` file in the repository root.
If your project also defines its version in other files, add them to `.bumpversion.toml`.

For more details, see [conjikidow/bump-version-action](https://github.com/conjikidow/bump-version-action).
