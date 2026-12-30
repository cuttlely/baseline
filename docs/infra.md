# Infrastructure

Run **Infrastructure** manually or set `ENABLE_INFRA=true`. The detector examines tracked files. An empty repository schedules no tool jobs.

- Each directory containing `*.tf` or `*.tf.json` is checked separately. Terraform is the default. Set `IAC_TOOL=opentofu` to use `tofu`. Both run `fmt -check`, initialize with the backend disabled and run `validate`. TFLint checks recursively.
- Checkov scans the repository for Terraform, Kubernetes, Helm and Dockerfile configuration. Limit its directory when you split environments or add generated fixtures.
- Hadolint checks Dockerfiles. Compose validation runs `config -q` against each standard `compose.yml`, `compose.yaml`, `docker-compose.yml` or `docker-compose.yaml` file.
- Each `Chart.yaml` triggers Helm lint and template output validation. Kubeconform checks YAML containing top-level `apiVersion` and `kind` outside chart templates and GitHub settings. Configure schemas for custom resources before making this check required.

## Plans

Plans run only on `main` outside PRs and only if the `INFRA_CREDENTIALS_READY` secret is nonempty. This secret signals readiness. Configure restricted provider authentication in the plan step first. For HCP Terraform, supply `TF_API_TOKEN` for the CLI. Scope credentials to read-only planning and review access to remote state.

The plan step initializes the real backend. For a mix of reusable modules and deployment roots, limit its loop to deployment roots before setting the readiness secret. Mark confidential outputs sensitive and review log access. The workflow never applies changes.

## Image publishing

A root `Dockerfile` enables the separate **Container image** build. For another location, set `ENABLE_CONTAINER=true` and `CONTAINER_FILE` to the relative file path. The build context is the repository root. Exclude secrets, local settings and build caches with `.dockerignore`. PR and manual builds stay local to the runner. Main and release tag pushes publish to GHCR.
