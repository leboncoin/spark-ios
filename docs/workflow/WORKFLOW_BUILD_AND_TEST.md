# Build and Test Workflow

## Overview

This GitHub Actions workflow performs continuous integration tasks including building the project and running unit and snapshot tests.

## Workflow File

`.github/workflows/build-and-test.yml`

## Triggers

This workflow runs automatically and manually:

1. **Pull Request**: `pull_request`
   - Trigger: Automatically runs on pull requests
   - Types: `opened`, `edited`, `synchronize`
   - Purpose: Validate code changes before merging
   - Ensures all builds and tests pass before code review

2. **Manual Trigger**: `workflow_dispatch`
   - Can be manually triggered from the GitHub Actions tab
   - Navigate to Actions → "build-and-test" → "Run workflow"
   - Useful for running tests on-demand without creating a PR
   - Requires appropriate repository permissions

## Environment Variables

- `swift_version`: `6.2` - Swift version used for all jobs
- `xcode_path`: `/Applications/Xcode_26.6.app` - Xcode installation path
- `demo_app_name`: `SparkDemoApp` - Name of the demo app scheme, used to build it and to name the uploaded xcresult artifact

## Jobs

### 0. Detect changes Job

**Name**: Detect changes
**Runner**: macos-26

**Steps**:
1. **Checkout Action** - Checks out the repository using `actions/checkout@v6` with `fetch-depth: 0` (the base branch is needed for `git diff`)
2. **Set Swift Version** - Uses `swift-actions/setup-swift@v2.4.0` to configure Swift 6.2 (required to run the Swift script and `swift package dump-package`)
3. **Detect changes** - Runs the Swift script `.script/github-action-detect-changes.swift` on the files changed by the pull request. Manual runs execute everything, and if the script fails, everything is executed with a warning

See [GitHub Action Detect Changes Script](../script/SCRIPT_GITHUB_ACTION_DETECT_CHANGES.md) for details.

| Changed files | Build | Tests | Build Demo App (iOS + macOS) |
|---|---|---|---|
| `Modules/Theming`, `Modules/Common`, `.tools`, `Package.swift`, `Package.resolved`, `Makefile`, the detect changes script, this workflow | ✅ | ✅ all | ✅ |
| `Modules/Components/<X>` | ✅ | ✅ `<X>` + components depending on `<X>` (transitively) | ✅ |
| `Spark`, `Resources` | ✅ | ❌ | ✅ |
| `Demo`, `.demo`, `project.yml` | ❌ | ❌ | ✅ |
| Anything else (and every `*.md` file) | ❌ | ❌ | ❌ |

Skipped jobs are reported as successful, so they don't block required status checks.

To check locally: `CHANGED_FILES="Modules/Components/Badge/Sources/Core/A.swift" .script/github-action-detect-changes.swift`

### 1. Build Job

**Name**: Build
**Runner**: macos-26

**Steps**:
1. **Package name** - Logs the workspace path
2. **Set Swift Version** - Uses `swift-actions/setup-swift@v2.4.0` to configure Swift 6.2
3. **Get swift version** - Verifies Swift installation
4. **Select Xcode** - Configures Xcode 26.6
5. **Checkout Action** - Checks out the repository using `actions/checkout@v6`
6. **Get sourcery** - Installs Sourcery via `brew install sourcery` (required to generate code before building)
7. **Build** - Executes `make build` to build all packages

### 2. Tests Job

**Name**: Tests
**Runner**: macos-26

**Steps**:
1. **Package name** - Logs the workspace path
2. **Set Swift Version** - Uses `swift-actions/setup-swift@v2.4.0` to configure Swift 6.2
3. **Get swift version** - Verifies Swift installation
4. **Select Xcode** - Configures Xcode 26.6
5. **Checkout Action** - Checks out the repository using `actions/checkout@v6`
6. **Get sourcery** - Installs Sourcery via `brew install sourcery` (required to generate code before testing)
7. **Test** - Executes `make test TEST_TARGETS=...` with a 30-minute timeout (empty `TEST_TARGETS` runs all tests)
8. **Upload xcresult file** - On failure, uploads the `.xcresult` bundle as an artifact (`actions/upload-artifact@v6`), retained for 15 days

### 4. Build Demo App Job

**Name**: Build Demo App
**Runner**: macos-26

**Steps**:
1. **Select Xcode** - Configures Xcode 26.6
2. **Checkout Action** - Checks out the repository using `actions/checkout@v6`
3. **Run xcodegen** - Uses `xavierLowmiller/xcodegen-action@1.2.2` to generate the Xcode project from `project.yml`
4. **Build** - Executes `make build-demo-app` to build the demo app scheme for the iOS Simulator (`iPhone 17`, `OS=26.2`)
5. **Upload xcresult file** - On failure, uploads the `.xcresult` bundle as an artifact (`actions/upload-artifact@v6`), retained for 15 days

### 5. Build macOS Demo App Job

**Name**: Build macOS Demo App
**Runner**: macos-26
**Condition**: same as the Build Demo App job (`run_demo`)

**Steps**:
1. **Select Xcode** - Configures Xcode 26.6
2. **Checkout Action** - Checks out the repository using `actions/checkout@v6`
3. **Run xcodegen** - Uses `xavierLowmiller/xcodegen-action@1.2.2` to generate the Xcode project from `project.yml`
4. **Build** - Executes `make build-macos-demo-app` to build the demo app scheme for macOS (`platform=macOS`)
5. **Upload xcresult file** - On failure, uploads the `SparkDemoApp-macOS.xcresult` bundle as an artifact (`actions/upload-artifact@v6`), retained for 15 days

## Notes

- All jobs run in parallel on macOS 26 runners
- Each job independently sets up Xcode; the Build, Unit Test, and Snapshot Test jobs also set up Swift
- Test jobs have a 15-minute timeout to prevent hanging
- The Build Demo App and Build macOS Demo App jobs upload the xcresult bundle as an artifact only when the build fails, to help diagnose the failure
- Runner information is available at:
  - General: https://github.com/actions/runner-images
  - macOS-specific: https://github.com/actions/runner-images/tree/main/images/macos

## Usage

This workflow automatically runs on all pull requests to ensure code quality. It can also be manually triggered when you need to verify that:
- All packages build successfully
- All unit tests pass
- All snapshot tests pass
- The demo app builds successfully (iOS and macOS)

**Automatic Execution**:
- Runs when a pull request is opened
- Runs when a pull request is edited
- Runs when new commits are pushed to a pull request branch (synchronize)

**Manual Execution**:
- Can be triggered from the GitHub Actions tab for on-demand testing

## Related Files

- `.script/github-action-detect-changes.swift` - Decides which jobs must run
- `Makefile` - Contains the `build`, `test-unit`, `test-snapshots`, and `build-demo-app` and `build-macos-demo-app` targets
