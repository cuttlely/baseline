# Security checks

Use [private vulnerability reporting](../SECURITY.md) for suspected exposures. Revoke compromised credentials first. Check logs, artifacts and dependent services for further exposure before sharing a sanitized summary.

## Default checks

- **Secret scanning** runs TruffleHog with full history available and verified findings only. The action chooses the commit range for pushes and PRs. Manual runs can inspect history. Verification can contact credential providers. A clean result cannot rule out unsupported or unverified secrets.
- **Dependency review** checks PRs for new high or critical vulnerabilities. It runs automatically on public repositories; on private repositories, enable the dependency graph / GitHub Advanced Security and set the repository variable `DEPENDENCY_REVIEW_ENABLED=true`. Review indirect dependencies and lockfile changes alongside the check.
- **CodeQL** runs on main pushes, PRs, Monday mornings UTC and manual requests. On public repositories — or on private repositories with GitHub Advanced Security enabled and the repository variable `CODE_SCANNING_ENABLED=true` — CodeQL uploads SARIF results directly to GitHub Code Scanning alerts. On private repositories without that variable set, CodeQL still runs the full analysis with `upload: never`, attaches the SARIF output as a workflow artifact (`codeql-sarif-<language>`), and fails the job if any error-level finding is reported. Going public, or turning on GHAS and setting `CODE_SCANNING_ENABLED=true`, enables upload and Code Scanning alerts automatically.

CodeQL inspects tracked file extensions. To override detection, set `CODEQL_LANGUAGES` to a JSON array such as `["python","go"]`. Valid IDs are `actions`, `javascript-typescript`, `python`, `go`, `java-kotlin`, `swift`, `ruby`, `cpp` and `csharp`. Workflow YAML always adds `actions`. Go, Java/Kotlin and Swift use automatic builds. Adapt build setup for custom toolchains.

## Dependabot

[`.github/dependabot.yml`](../.github/dependabot.yml) starts with only `github-actions` active so an empty template repository does not produce failing update runs for missing manifests. Commented, ready-to-uncomment blocks for nine additional ecosystems (`npm`, `pip`, `gomod`, `gradle`, `maven`, `docker`, `terraform`, `bundler` and `pub`) live in the same file. Uncomment each ecosystem as you add its manifest and adjust `directory` if manifests live in a subdirectory.

## Maintain the checks

Review grouped Dependabot PRs weekly. Verify the upstream release and full commit ID before accepting any action update. Keep its version comment current. Review token permissions and ensure credentials stay out of PR steps, diagnostic output and archives. Protect release refs, configure the `release` GitHub environment with required reviewers and branch/tag rules for release and store-distribution jobs, and restrict who may dispatch privileged work.
