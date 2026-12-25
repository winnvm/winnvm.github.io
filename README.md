# WinNvm Documentation

Source repository for the [WinNvm] documentation website, published at [https://winnvm.github.io](https://winnvm.github.io).

Built with [Jekyll] and the [Just the Docs] theme, and deployed automatically with [GitHub Pages] and GitHub Actions.

## Prerequisites

- Ruby (GitHub Actions builds with Ruby `3.2`)
- [Bundler]
- Optionally `make` or [`just`](https://github.com/casey/just) for task shortcuts

Dependencies (including `jekyll` and `just-the-docs`) are managed in [`Gemfile`](Gemfile).

## Building and previewing locally

Run any of the options below from the repository root. The generated site is written to `_site`, and local preview is served at `http://localhost:4000` (with LiveReload on port `8888`).

### Using Bundler

Install dependencies:

```sh
bundle install
```

Build the site:

```sh
bundle exec jekyll build
```

Validate front matter as CI does on pull requests:

```sh
bundle exec jekyll build --strict_front_matter
```

Clean and run locally with live reload (including drafts):

```sh
bundle exec jekyll clean
bundle exec jekyll serve --livereload --livereload_port 8888 --draft --host 0.0.0.0
```

### Using Make

Targets are defined in [`Makefile`](Makefile) (`build` and `run` run `install` first):

```sh
make install  # Install Ruby gem dependencies
make build    # Build the Jekyll site
make clean    # Clean generated Jekyll site and cache files
make run      # Clean and serve locally with live reload
```

### Using Just

Recipes are defined in [`Justfile`](Justfile) (`build` and `run` run `install` first):

```sh
just          # List available recipes
just install  # Install Ruby gem dependencies
just build    # Build the Jekyll site
just clean    # Clean generated Jekyll site and cache files
just run      # Clean and serve locally with live reload
```

## Repository structure

- [`index.md`](index.md) — Home page
- `docs/getting_started/` — Installation, configuration, and usage documentation
- `docs/releases/` — Version-specific release documentation
- [`_config.yml`](_config.yml) — Jekyll and Just the Docs configuration
- `_includes/` and [`_sass/custom/custom.scss`](_sass/custom/custom.scss) — Theme customizations (dark/light mode toggle, Ubuntu and Ubuntu Mono fonts, custom footer)
- `.github/workflows/` — GitHub Actions build and deployment workflows
- [`Makefile`](Makefile) and [`Justfile`](Justfile) — Local development commands

## Deployment and CI

- **Deploy to GitHub Pages** ([`.github/workflows/pages.yml`](.github/workflows/pages.yml)): Builds and deploys the site to [https://winnvm.github.io](https://winnvm.github.io) on pushes to `master`, or when triggered manually via `workflow_dispatch`.
- **PR build check** ([`.github/workflows/pr-build.yml`](.github/workflows/pr-build.yml)): Runs `bundle exec jekyll build --strict_front_matter` on pull requests targeting `master` or `develop` and uploads `_site` as a build artifact.
- **Dependency updates** ([`.github/dependabot.yml`](.github/dependabot.yml)): Dependabot checks Bundler dependencies daily and opens PRs against `develop`.

## Licensing and Attribution

This repository is licensed under the [MIT License](LICENSE).

Originally scaffolded from [just-the-docs-template] using the [Just the Docs] theme. The GitHub Pages deployment workflow is based on GitHub's [starter workflows] ([license][actions/starter-workflows]).

[WinNvm]: https://github.com/winnvm/winnvm
[Jekyll]: https://jekyllrb.com
[Just the Docs]: https://just-the-docs.github.io/just-the-docs/
[GitHub Pages]: https://docs.github.com/en/pages
[Bundler]: https://bundler.io
[just-the-docs-template]: https://github.com/just-the-docs/just-the-docs-template
[starter workflows]: https://github.com/actions/starter-workflows/blob/main/pages/jekyll.yml
[actions/starter-workflows]: https://github.com/actions/starter-workflows/blob/main/LICENSE
