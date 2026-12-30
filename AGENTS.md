# Working agreements

Read the issue, nearby code, project notes and relevant guides in `docs/`. Check the working tree first. Preserve other contributors' edits. Keep the change focused and ask before destructive work.

## Verification

- The Makefile owns `lint`, `typecheck`, `test` and `build`. The justfile delegates to it. Keep both interfaces stable and independent of the caller's environment.
- Reproduce the problem first. Add a regression check, run the narrowest useful test, then run `make verify` on the final change. Run `actionlint` after workflow edits.
- Inspect the diff and results. A placeholder, skip or retry needs an explanation. Never claim a check passed without observing its result.
- Before merge, require green local verification, green CI on the current revision and independent review. If any gate is pending or unavailable, say so and record the remaining work.

## Delivery

Use a small, focused branch and one pull request per change. Describe behavior, risk, tests and rollback. Update documentation alongside the change. Resolve review feedback, rerun affected checks and squash-merge through the protected branch.

Keep secrets out of code, logs, test fixtures, screenshots, artifacts and project notes. Scope credentials to the steps that need them. Keep actions pinned to reviewed full commit IDs with version comments. Use private reporting for suspected vulnerabilities.
