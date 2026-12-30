# iOS and TestFlight

Set `ENABLE_IOS=true` or run **iOS** manually. A tracked Xcode project or workspace enables tests on macOS. Share your test scheme in source control.

With a root `Gemfile` and `fastlane/Fastfile`, define an `ios test` lane. Otherwise the runner uses `xcodebuild test` with an available iPhone simulator. It prefers an external `.xcworkspace` over a `.xcodeproj` and assumes the scheme matches the file's base name. Set `IOS_SCHEME` if needed. Select an explicit project path when there are several apps.

## Distribution

Provide Fastlane through Bundler and implement an `ios testflight` lane. The lane must import the signing identity into a temporary keychain, install the profile, archive the app, authenticate and upload to TestFlight. Clean up temporary files and the keychain even on failure.

| Secret | Lane input |
| --- | --- |
| `IOS_CERTIFICATE_BASE64` | Base64 distribution certificate and private key as a PKCS#12 file |
| `IOS_CERTIFICATE_PASSWORD` | Password to unlock that file |
| `IOS_PROVISIONING_PROFILE_BASE64` | Base64 provisioning profile for the app |
| `APP_STORE_CONNECT_API_KEY_JSON` | App Store Connect API key JSON for Fastlane |

Only a matching tag push or manual run with all four secrets can reach the lane after tests pass. Review the selected revision, build number and tester groups before dispatch. Confirm processing completes in App Store Connect.

### Missing or partial credentials

When the distribution job runs inside the `release` environment:
- If **no** required credentials are configured on a tag push (or a manual run with `upload=false`), the job emits a `::warning::` annotation and a step-summary line naming the missing secrets and exits 0.
- If credentials are **partially** configured, the job fails with `::error::` listing the missing secrets.
- On a manual `workflow_dispatch` with `upload=true` (the default), missing credentials fail the job.
