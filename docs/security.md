# Security checks

Use [private vulnerability reporting](../SECURITY.md) for suspected exposures. Revoke compromised credentials first. Check logs, artifacts and dependent services for further exposure before sharing a sanitized summary.

## Default checks

- **Secret scanning** runs TruffleHog with full history available and verified findings only. The action chooses the commit range for pushes and PRs. Manual runs can inspect history. Verification can contact credential providers. A clean result cannot rule out unsupported or unverified secrets.
- **Dependency review** checks PRs for new high or critical vulnerabilities. Enable the dependency graph. Review indirect dependencies and lockfile changes alongside the check.
- **CodeQL** runs on main pushes, PRs, Monday mornings UTC and manual requests. Configure advanced setup and turn off conflicting default setup. Check repository eligibility for code scanning and dependency review, especially for private repositories.

CodeQL inspects tracked file extensions. To override detection, set `CODEQL_LANGUAGES` to a JSON array such as `["python","go"]`. Valid IDs are `actions`, `javascript-typescript`, `python`, `go`, `java-kotlin`, `swift`, `ruby`, `cpp` and `csharp`. Workflow YAML always adds `actions`. Go, Java/Kotlin and Swift use automatic builds. Adapt build setup for custom toolchains.

## Maintain the checks

Review grouped Dependabot PRs weekly. Verify the upstream release and full commit ID before accepting any action update. Keep its version comment current. Review token permissions and ensure credentials stay out of PR steps, diagnostic output and archives. Protect release refs and restrict who may dispatch privileged work.
