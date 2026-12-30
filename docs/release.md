# Release runbook

## Prepare

1. Confirm an independent review and successful checks for the intended commit. Check that the Makefile contains real project commands.
2. Select **Release preparation**, choose the ref and supply a version such as `1.2.3`. A leading `v` is optional. Keep `dry_run=true` for a one-day rehearsal. Set it to false for a candidate retained for 14 days. Both modes have read-only repository access.
3. Download and unpack the Actions artifact. Run `sha256sum -c SHA256SUMS.txt` in the unpacked directory. Compare `release-manifest.json` with the intended tag and commit. Inspect the archive contents before approval.

The packager archives the committed tree with a versioned prefix and commit timestamps. `gzip -n` omits the local file name and time. The manifest contains no run-specific values. Generated binaries and untracked files are excluded. For project-specific assets, extend the shared packaging script and checksum list, then test reproducibility again.

## Publish

Create a protected tag such as `v1.2.3` on the reviewed commit. Pushing the tag starts **Release publication**. Manual publication requires the full existing tag. Tag pushes may also start image or mobile distribution.

The read-only job checks out the selected revision, runs `make verify` and rebuilds the assets. The write-enabled job downloads only that run's artifact, checks the tag target and checksums, then creates the GitHub Release with generated notes. Compare the published checksums to the candidate and test a fresh download.

## Recovery

If verification fails, inspect the failed job and correct the source through review. Check for an existing release and partial uploads before retrying. Keep published tags immutable. For a bad release, communicate the affected versions, restore the previous known-good deployment and publish a corrected version under a new tag.

The `publish` job runs inside the `release` GitHub environment. Configure required reviewers and branch/tag protection rules on that environment before publishing production tags.
