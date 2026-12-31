# Blog

[![CI/CD](https://gitea.bretek.duckdns.org/bretek/blog/actions/workflows/deploy.yaml/badge.svg?branch=main)](https://gitea.bretek.duckdns.org/bretek/blog/actions?workflow=deploy.yaml)

Personal blog built with [Hugo](https://gohugo.io/) (`hello-friend-ng` theme) and deployed to an Azure Static Web App (SWA).

## Structure

- `blog/` — Hugo site
- `infra/` — OpenTofu configuration for the Azure SWA
- `.github/workflows/` — CI/CD with build and deployment
- `shell.nix` / `npins/` — Fully pinned nix development shell

## Local development

```sh
# enter dev shell with all build dependencies
nix-shell

# fetch theme submodule
git submodule update --init --recursive

# run locally
cd blog
hugo server
```

> **Note:** The theme (`blog/themes/hello-friend-ng`) is a private Git submodule (see `.gitmodules`). If you fork this repo, update `.gitmodules` to point to your own theme repo (or a public `hello-friend-ng` fork), then run `git submodule sync --recursive && git submodule update --init --recursive`.

Site runs at `http://localhost:1313/` (development config).

## Build

```sh
cd blog
hugo --environment production
```

Generated output is written to `blog/public/`.

## Deployment

Pushing to `main` runs the CI then deployment, which:

1. Applies OpenTofu in `infra/` (`env/prod.tfvars`, remote state via `env/prod.backend.hcl`)
2. Builds the Hugo site with the deployed SWA URL as `--baseURL`
3. Deploys `blog/public/` to Azure using the SWA CLI

## Live site

The production site deployment can be found at [example.com](https://www.example.com).
