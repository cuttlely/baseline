# Mobile projects

Use `ENABLE_MOBILE=true` for shared app checks or select **Mobile** in Actions for a manual run. The jobs detect independent projects at the repository root.

## React Native and Expo

Declare `react-native` or `expo` in dependencies or development dependencies in `package.json`. Provide non-interactive `lint` and `test` scripts and commit a package lock. The job installs dependencies and runs the available scripts.

For remote builds, link the project to EAS, configure `eas.json` and provision credentials for both platforms before storing `EXPO_TOKEN` in the `release` GitHub environment. A version tag push (`v*.*.*`) or manual run can then start a non-interactive build for both platforms under `environment: release`. The workflow returns after submission. Confirm completion in EAS before distributing the result.

## Flutter

A root `pubspec.yaml` selects stable Flutter. The job resolves packages, runs `flutter analyze` and `flutter test`, then builds a debug APK. Change the build target if your app supports another platform.

## Device checks

Try first launch, offline recovery, interrupted sessions, permission denial, large text and assistive technology on a device. Follow the [iOS](ios.md) and [Android](android.md) guides for signed distribution.
