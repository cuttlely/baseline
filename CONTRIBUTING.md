# Contributing

For a defect, include a minimal reproducer and expected behavior. For a proposal, explain who benefits and how to measure success. Report security issues [privately](SECURITY.md).

1. Start a focused branch from current `main` in your checkout or repository copy.
2. Add a regression test for the behavior. Keep unrelated cleanup separate. Update user guidance, examples and handoff notes as needed.
3. Run `make verify` or `just verify`. Report any placeholder targets. Run `actionlint` after workflow changes and exercise both enabled and missing-file cases.
4. Open a small pull request with the evidence, compatibility impact and rollback steps. Remove sensitive details from output and images.
5. Obtain an independent review and resolve comments. Confirm required checks are green on the latest revision before a squash merge.

For interface changes, include keyboard and assistive technology results against the [UX checklist](docs/ux.md). For dependency updates, review the release notes, lockfile and permission changes.
