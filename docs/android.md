# Android and Play internal testing

Set `ENABLE_ANDROID=true` or run **Android** manually. Commit an executable Gradle wrapper in the root or `android/`. The root takes precedence. The check job selects Java 17, configures Gradle and runs `./gradlew lint test assembleDebug`.

## Signing

The release job requires a matching tag push or a manual run, a passing check and all four signing secrets.

| Secret | Value |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Base64 upload keystore |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Upload key alias |
| `ANDROID_KEY_PASSWORD` | Upload key password |

The job runs `./gradlew :app:bundleRelease` and signs one unsigned AAB from `app/build/outputs/bundle/release`. Adjust the task and directory for other modules or flavors. Only the signed file is kept as an artifact for seven days.

## Internal track

Set `ANDROID_PACKAGE_NAME` to the application ID. Grant a service account access to the app's internal testing track and store its credentials as `ANDROID_PLAY_SERVICE_ACCOUNT_JSON`. With that secret present, the job uploads the signed bundle to `internal`. Leave it unset for signing alone.

Use a new version code for each upload. Verify signing identity, install the build through the internal testing link and test an upgrade from the current release before promotion.

### Missing or partial credentials

When the distribution job runs inside the `release` environment:
- If **no** required credentials are configured on a tag push (or a manual run with `upload=false`), the job emits a `::warning::` annotation and a step-summary line naming the missing secrets and exits 0.
- If credentials are **partially** configured, the job fails with `::error::` listing the missing secrets.
- On a manual `workflow_dispatch` with `upload=true` (the default), missing credentials fail the job.
