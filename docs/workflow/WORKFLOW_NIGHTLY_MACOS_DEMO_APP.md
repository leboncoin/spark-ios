# Nightly macOS Demo App Workflow

## Overview

This GitHub Actions workflow builds the macOS demo app (`SparkDemoApp`) from the `main` branch and uploads it as a downloadable artifact.

The macOS demo app uses the latest successful run of this workflow: on launch, if its version is older than the latest Spark release tag, it shows an alert with a link to this artifact.

## Workflow File

`.github/workflows/nightly-macos-demo-app.yml`

## Triggers

1. **Schedule**: `0 0 * * 0-4` - At 00:00 UTC on every day-of-week from Sunday through Thursday
2. **Manual Trigger**: `workflow_dispatch` - Actions → "🌙 Nightly macOS demo app" → "Run workflow" (useful right after a release)

## Environment Variables

- `app_name`: `SparkDemoApp` - Scheme and product name of the demo app
- `artifact_name`: `SparkMacOSDemoApp` - Name of the uploaded artifact
- `swift_version`: `6.2` - Swift version
- `xcode_path`: `/Applications/Xcode_26.6.app` - Xcode installation path
- `derived_data_path`: `.derivedData/` - Derived data path (must match the Makefile)

## Job

### Build macOS Demo App

**Runner**: macos-26

**Steps**:
1. **Set Swift Version** - Uses `swift-actions/setup-swift@v2.4.0`
2. **Get swift version** - Verifies the Swift installation
3. **Select Xcode** - Configures Xcode 26.6
4. **Checkout Action** - Checks out the repository using `actions/checkout@v6`
5. **Run xcodegen** - Generates the Xcode project from `project.yml`
6. **Build** - Executes `make build-macos-demo-app`
7. **Upload xcresult file** - On failure, uploads `SparkDemoApp-macOS.xcresult` (1-day retention)
8. **Zip the demo app** - Zips `.derivedData/Build/Products/Debug/SparkDemoApp.app` with `ditto` (keeps symlinks, permissions and signature)
9. **Upload demo app file** - Uploads `SparkDemoApp.zip` as the `SparkMacOSDemoApp` artifact (7-day retention)

## Install the app

1. Open the latest successful run of the workflow and download the `SparkMacOSDemoApp` artifact (a GitHub login is required).
2. Unzip it (twice: the GitHub artifact zip, then `SparkDemoApp.zip`).
3. The app is ad-hoc signed (not notarized), so remove the quarantine attribute before opening it:
   ```bash
   xattr -dr com.apple.quarantine SparkDemoApp.app
   ```

## Related Files

- `Makefile` - `build-macos-demo-app` target
- `.demo/Info.plist` - The app version (`CFBundleShortVersionString`), aligned with the release tag by the `spark-release` skill
