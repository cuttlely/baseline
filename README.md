# Universal GitHub template

Start a project with four stable CI checks, security scanning and a two-stage release process. The core checks require Make and a shell. Project commands, language setup and distribution credentials are yours to choose.

## Quick Start

1. Select **Use this template** → **Create a new repository**. Set the default branch to `main` and enable Actions.
2. Clone your repository, run `make verify` and inspect all four messages. The initial targets succeed so you can test the automation before adding code. **A placeholder passing provides no evidence about your application.**
3. Add your source, a reproducible dependency setup and real commands in [Makefile](Makefile). Run each target from a clean checkout. Confirm that a deliberate failure turns the corresponding check red.
4. Update [CODEOWNERS](CODEOWNERS) with reviewers who have write access. Copy `.projects/_template` to `.projects/<project-name>` for a handoff.
5. Set the repository controls below. Try relevant optional workflows manually, then enable the ones you want on every applicable change.


> **Note on private repositories and release protection:** On private repositories without GitHub Advanced Security, CodeQL still runs full analysis with `upload: never`, attaches the SARIF report as a workflow artifact, and fails on error-level findings; going public, or enabling GHAS and setting `CODE_SCANNING_ENABLED=true`, turns on Code Scanning upload and alerts. Similarly, `dependency-review` runs automatically on public repositories and on private repositories once `DEPENDENCY_REVIEW_ENABLED=true` is set. Configure a GitHub `release` environment with required reviewers and branch/tag protection rules before storing signing or store-upload secrets.

## Task contract

| Make | Just | Expected result |
| --- | --- | --- |
| `make lint` | `just lint` | Report style and static analysis violations |
| `make typecheck` | `just typecheck` | Check types, schemas or interfaces |
| `make test` | `just test` | Exercise behavior and regressions |
| `make build` | `just build` | Produce a usable build or validate packaging |
| `make verify` | `just verify` | Run lint, typecheck, test and build in order |

`make help` lists the commands. The [justfile](justfile) delegates to Make so both entry points share exit codes and behavior. Each CI job starts on a clean runner. Keep each task independent and let failures propagate. See [application setup](docs/application.md) for adapting the contract.

## Workflow inventory

Here **main** means a push to `main`, **PR** means `pull_request`, **tag** means a push matching `v*.*.*`, and **manual** means `workflow_dispatch`. A manual run bypasses an opt-in variable. It still checks files and credentials, and **can distribute a build**.

| Workflow | Default | Events | Enable variable or condition |
| --- | --- | --- | --- |
| [CI](.github/workflows/ci.yml) | On | main, PR, merge queue, manual | Always runs all four checks |
| [CodeQL](.github/workflows/codeql.yml) | On | main, PR, Monday 04:23 UTC, manual | Detects languages, including Actions |
| [Security](.github/workflows/security.yml) | On | main, PR, manual | Secret scan on all events, dependency review on PRs |
| [Release preparation](.github/workflows/release-prepare.yml) | On | manual | Required `version`, `dry_run` defaults to true |
| [Release publication](.github/workflows/release-publish.yml) | On | tag, manual | Manual runs require an existing `tag` |
| [Container image](.github/workflows/container-image.yml) | On | main, PR, tag, manual | Root `Dockerfile` or `ENABLE_CONTAINER=true`, pushes only on main and tag events |
| [Infrastructure](.github/workflows/infra.yml) | Off | main, PR, manual | `ENABLE_INFRA=true` |
| [Web UI](.github/workflows/web-ui.yml) | Off | main, PR, manual | `ENABLE_WEB=true` |
| [Backend](.github/workflows/backend.yml) | Off | main, PR, manual | `ENABLE_BACKEND=true` |
| [Mobile](.github/workflows/mobile.yml) | Off | main, PR, tag, manual | `ENABLE_MOBILE=true` |
| [iOS](.github/workflows/ios.yml) | Off | main, PR, tag, manual | `ENABLE_IOS=true` |
| [Android](.github/workflows/android.yml) | Off | main, PR, tag, manual | `ENABLE_ANDROID=true` |

Infrastructure watches configuration, Dockerfiles, YAML and its discovery script. Other optional sets ignore changes confined to Markdown, `docs/` or `.projects/` on branch pushes and PRs. Required checks have no path filters. New PR runs cancel older runs for that PR. Active `main` runs are not canceled in progress.

[Dependabot](.github/dependabot.yml) starts with `github-actions` active so an empty repository stays green. Nine additional ecosystems (`npm`, `pip`, `gomod`, `gradle`, `maven`, `docker`, `terraform`, `bundler`, `pub`) are included as ready-to-uncomment blocks in `.github/dependabot.yml` — uncomment each one once its manifest exists and adjust `directory` for nested projects.

## Variables and secrets

Use **Settings → Secrets and variables → Actions**. Enter enable flags as repository variables with the value `true`. Leave unused secrets unset. GitHub supplies `GITHUB_TOKEN` automatically. For Mobile, iOS, and Android distribution jobs (`environment: release`), missing credentials warn and skip on tag pushes (or manual runs with `upload=false`), while partial credentials or manual runs with `upload=true` (default) fail with an error.

| Set | Repository variables | Secrets and prerequisites |
| --- | --- | --- |
| CI | None | None |
| [CodeQL and security](docs/security.md) | Optional `CODEQL_LANGUAGES` JSON array; `CODE_SCANNING_ENABLED=true` and `DEPENDENCY_REVIEW_ENABLED=true` for private repos with GHAS | No custom secrets. Public repos upload CodeQL SARIF and run dependency review automatically |
| [Releases](docs/release.md) | None | `GITHUB_TOKEN` with contents write only in the publish job |
| Container | Optional `ENABLE_CONTAINER` and `CONTAINER_FILE` for a custom file path | `GITHUB_TOKEN` with package write access for GHCR |
| [Infrastructure](docs/infra.md) | `ENABLE_INFRA`, optional `IAC_TOOL=opentofu` | Plans require `INFRA_CREDENTIALS_READY` and working provider access. Optional `TF_API_TOKEN` for HCP Terraform |
| [Web](docs/ui.md) | `ENABLE_WEB` | None |
| [Backend](docs/application.md) | `ENABLE_BACKEND` | None |
| [Mobile](docs/mobile.md) | `ENABLE_MOBILE` | `EXPO_TOKEN` in the `release` environment (EAS builds on tag or manual run) |
| [iOS](docs/ios.md) | `ENABLE_IOS`, optional `IOS_SCHEME` | Store `IOS_CERTIFICATE_BASE64`, `IOS_CERTIFICATE_PASSWORD`, `IOS_PROVISIONING_PROFILE_BASE64` and `APP_STORE_CONNECT_API_KEY_JSON` in the `release` environment |
| [Android](docs/android.md) | `ENABLE_ANDROID`, `ANDROID_PACKAGE_NAME` for Play | Store `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD` and optional `ANDROID_PLAY_SERVICE_ACCOUNT_JSON` in the `release` environment |

## Recommended GitHub settings

- **General** — Allow squash merges only and automatically delete the head branch after merge.
- **Actions** — Set default workflow token permissions to read-only. Allow the pinned actions in this repository and review any increases in access.
- **Main ruleset** — Target `refs/heads/main`. Block deletions and non-fast-forward pushes (force pushes). Require pull requests with at least one independent approval and resolved conversations. Require strict status checks `lint`, `typecheck`, `test` and `build` with the branch up to date before merging. Select the checks after their first successful run. Require linear history where practical. Signed commits are optional.
- **Release tags ruleset** — Target `refs/tags/v*`. Block deletions, updates and non-fast-forward pushes. Restrict creation to trusted release maintainers.
- **Release environment** — Create a `release` environment with required reviewers and deployment branch/tag rules before adding signing or store-upload secrets (note: required reviewers on private repositories require a paid GitHub plan).
- **Security** — Enable private vulnerability reporting, dependency alerts and security updates. Confirm code scanning availability before relying on its results.

## Adapting the template

Choose supported runtime versions and lock dependencies. Add setup to every job that invokes your tools, including release verification. Keep the four check names stable. Review the [UX checklist](docs/ux.md), document configuration examples with fake values and run a [release rehearsal](docs/release.md) before creating a tag. Replace this introduction with your project's purpose, installation steps and a working example.

Read [Contributing](CONTRIBUTING.md) before submitting changes and [Security](SECURITY.md) for private reports. Licensed under [Apache-2.0](LICENSE).
