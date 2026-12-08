# Changelog

## [Unreleased]

## [2.7.0]

_08/12/2026_

### ✨ New Features

#### macOS
- Made Spark compatible with macOS ([#1170](https://github.com/leboncoin/spark-ios/pull/1170))

#### DotsIndicator Component
- Added the automatic mode, the loop modes and the swipe position ([#1173](https://github.com/leboncoin/spark-ios/pull/1173))

#### SelectionControls Component
- Added the `touchUpInside` event sent on tap for the UIKit views ([#1171](https://github.com/leboncoin/spark-ios/pull/1171))
- Added a one slot content init to the checkbox and radio cards ([#1174](https://github.com/leboncoin/spark-ios/pull/1174))

### 🚀 Improvements

#### ProgressBar Component
- Migrated the SwiftUI components to the Token + ViewModifier architecture ([#1176](https://github.com/leboncoin/spark-ios/pull/1176))

### 📱 Demo App Improvements

- Added action and selection sections to the SwiftUI showcase pages ([#1175](https://github.com/leboncoin/spark-ios/pull/1175))
- Fixed the components grid scroll jumping on macOS ([#1177](https://github.com/leboncoin/spark-ios/pull/1177))

### 🔧 Infrastructure & CI/CD

- Updated the workflows to run the linter before the build and test jobs ([#1172](https://github.com/leboncoin/spark-ios/pull/1172))

## [2.6.0]

_04/12/2026_

### 💥 Breaking Changes

#### Popover Component
- Removed `PopoverBackgroundView` and `PopoverBackgroundConfiguration`: the UIKit `PopoverViewController` now always uses the system background ([#1160](https://github.com/leboncoin/spark-ios/pull/1160))

### ✨ New Features

#### DotsIndicator Component
- Added the SwiftUI DotsIndicator component with sizes, intents and tap interactions ([#1163](https://github.com/leboncoin/spark-ios/pull/1163))

#### SelectionControls Component
- Added the SwiftUI RadioCard and RadioCardGroup components ([#1167](https://github.com/leboncoin/spark-ios/pull/1167))
- Added the SwiftUI CheckboxCard and CheckboxCardGroup components, and the error intent on the cards ([#1168](https://github.com/leboncoin/spark-ios/pull/1168))

#### Icon Component
- Added the `ai` intent ([#1158](https://github.com/leboncoin/spark-ios/pull/1158))

### 🚀 Improvements

#### Icon Component
- Migrated the SwiftUI icon to `IconToken` exposed through `theme.component.icon` and view modifiers ([#1158](https://github.com/leboncoin/spark-ios/pull/1158))

#### Popover Component
- Replaced the use cases and view models with `PopoverToken` and view modifiers, and added the `sparkPopover` modifier (the legacy `popover(theme:intent:...)` is deprecated) ([#1160](https://github.com/leboncoin/spark-ios/pull/1160))

#### Chip Component
- Rebranded the chip with the support intent, the pressed scale animation and the extra content color ([#1166](https://github.com/leboncoin/spark-ios/pull/1166))
- Migrated the SwiftUI chip to the token and view modifiers architecture ([#1166](https://github.com/leboncoin/spark-ios/pull/1166))

#### Components
- Replaced the animation constants with the Animation token ([#1164](https://github.com/leboncoin/spark-ios/pull/1164))

### 📚 Documentation

- Clarified the sourcery command usage ([#1161](https://github.com/leboncoin/spark-ios/pull/1161))

### 🔧 Infrastructure & CI/CD

- Renamed the snapshot scenario test cases to readable names and re-recorded the snapshots ([#1169](https://github.com/leboncoin/spark-ios/pull/1169))

### 🧹 Chores

- Asked to create the GitHub pull request in the spark-push skill ([#1159](https://github.com/leboncoin/spark-ios/pull/1159))
- Added the spark-jira-ticket skill ([#1162](https://github.com/leboncoin/spark-ios/pull/1162))
- Updated the spark-create-component skill for SwiftUI-only components with tokens ([#1165](https://github.com/leboncoin/spark-ios/pull/1165))

## [2.5.0]

_18/11/2026_

### ✨ New Features

#### Iconography
- Updated the icons ([#1153](https://github.com/leboncoin/spark-ios/pull/1153))

### 🐛 Bug Fixes

#### InputOTP Component
- Removed the rejected characters from the hidden text field ([#1154](https://github.com/leboncoin/spark-ios/pull/1154))

### 🔧 Infrastructure & CI/CD

- Added then reverted a random branch ID on the PR icon updates workflow ([#1155](https://github.com/leboncoin/spark-ios/pull/1155), [#1156](https://github.com/leboncoin/spark-ios/pull/1156))
- Fixed the recursive runs on the PR icon updates workflow ([#1157](https://github.com/leboncoin/spark-ios/pull/1157))

## [2.4.0]

_09/11/2026_

### ✨ New Features

#### SegmentedControl Component
- Added the disabled state on the items ([#1150](https://github.com/leboncoin/spark-ios/pull/1150))

### 🚀 Improvements

#### Theming
- Sped up the theme comparison ([#1152](https://github.com/leboncoin/spark-ios/pull/1152))

### 📚 Documentation

- Added the release documentation and removed the changelog workflow ([#1149](https://github.com/leboncoin/spark-ios/pull/1149))

### 🧹 Chores

- Removed the unused deprecated components ([#1151](https://github.com/leboncoin/spark-ios/pull/1151))

## [2.3.0]

_05/11/2026_

### ✨ New Features

#### Theming
- Added `ComponentToken` exposed through `theme.component` ([#1131](https://github.com/leboncoin/spark-ios/pull/1131))

#### Common
- Added the `optionalBlink` modifier ([#1141](https://github.com/leboncoin/spark-ios/pull/1141))

### 🚀 Improvements

#### Components
- Replaced the Avatar rules with tokens exposed through `theme.component` ([#1130](https://github.com/leboncoin/spark-ios/pull/1130))
- Moved the Chip rules from use cases to tokens exposed through `theme.component` ([#1134](https://github.com/leboncoin/spark-ios/pull/1134))
- Replaced the InputOTP use cases and view models with tokens and view modifiers ([#1135](https://github.com/leboncoin/spark-ios/pull/1135))
- Replaced the CircularMeter view model and use cases with tokens and view modifiers ([#1137](https://github.com/leboncoin/spark-ios/pull/1137))
- Replaced the SegmentedControl view models and use cases with tokens and view modifiers ([#1136](https://github.com/leboncoin/spark-ios/pull/1136))
- Replaced the FileUpload use cases and view models with tokens and view modifiers ([#1133](https://github.com/leboncoin/spark-ios/pull/1133))

### 🐛 Bug Fixes

#### InputOTP Component
- Fixed the slot cursor blinking by using `optionalBlink` ([#1142](https://github.com/leboncoin/spark-ios/pull/1142))

#### SegmentedControl Component
- Fixed the height to stay constant when the selection changes ([#1143](https://github.com/leboncoin/spark-ios/pull/1143))
- Fixed the pressed background, now removed before moving the indicator ([#1144](https://github.com/leboncoin/spark-ios/pull/1144))

#### Common
- Fixed the `optionalAnimation` documentation ([#1141](https://github.com/leboncoin/spark-ios/pull/1141))

### 📚 Documentation

- Documented the SwiftUI-only token architecture and added the migrate-token skill ([#1138](https://github.com/leboncoin/spark-ios/pull/1138))
- Added the Context7 MCP documentation for consumers ([#1139](https://github.com/leboncoin/spark-ios/pull/1139))
- Updated the snapshot testing skill and templates ([#1140](https://github.com/leboncoin/spark-ios/pull/1140))

### 🔧 Infrastructure & CI/CD

- Migrated the snapshot tests to Swift Testing ([#1127](https://github.com/leboncoin/spark-ios/pull/1127))
- Fixed the snapshot tests duration by running the verification on the main run loop ([#1132](https://github.com/leboncoin/spark-ios/pull/1132))
- Migrated the unit tests from XCTest to Swift Testing ([#1145](https://github.com/leboncoin/spark-ios/pull/1145))

## [2.2.1]

_27/10/2026_

### 🐛 Bug Fixes

#### Button Component
- Fixed the UIKit button intrinsic content size to include the padding ([#1128](https://github.com/leboncoin/spark-ios/pull/1128))

### 🔧 Infrastructure & CI/CD

- Updated the CI to run only the jobs impacted by the pull request changes
- Rewrote the detect changes script in Swift
- Updated the runners to macos-26 and Xcode 26.6

## [2.2.0]

_08/10/2026_

### 💥 Breaking Changes

- Removed iOS 16 support, iOS 17 is now the minimum deployment target ([#1125](https://github.com/leboncoin/spark-ios/pull/1125))

### 🐛 Bug Fixes

- Fixed the SparkCommon documentation URL

### 📚 Documentation

- Added a direct download link to the latest nightly demo app
- Added the simulator installation steps for the nightly demo app

### 🔧 Infrastructure & CI/CD

- Updated the nightly component listing workflows to run only on schedule

## [2.1.0]

_05/10/2026_

### ✨ New Features

#### Components
- Added visual identification to all SwiftUI and UIKit component views ([#1120](https://github.com/leboncoin/spark-ios/pull/1120))

#### SegmentedControl Component
- Added `sparkSegmentedControlRowLength(_:)` environment value to split segments into rows (default 4, 0 for a single line) ([#1122](https://github.com/leboncoin/spark-ios/pull/1122))

#### Iconography
- Added a script to generate the iconography DocC documentation, run by the icon update workflow ([#1123](https://github.com/leboncoin/spark-ios/pull/1123))

### 🚀 Improvements

- Migrated `AvatarViewModel` from `ObservableObject` to `@Observable` ([#1123](https://github.com/leboncoin/spark-ios/pull/1123))

### 🐛 Bug Fixes

- Fixed the Spinner rotation by starting it once the view model is set up ([#1121](https://github.com/leboncoin/spark-ios/pull/1121))
- Fixed DocC warnings by replacing symbol links to external types ([#1123](https://github.com/leboncoin/spark-ios/pull/1123))

### 📱 Demo App Improvements

- Added row length stepper and code syntax to the SegmentedControl demo ([#1122](https://github.com/leboncoin/spark-ios/pull/1122))
- Removed the deprecated SpinnerView from the Spinner demo ([#1121](https://github.com/leboncoin/spark-ios/pull/1121))

### 📚 Documentation

- Added 2.0.0 release notes and the changelog generation skill ([#1118](https://github.com/leboncoin/spark-ios/pull/1118))
- Added the Iconography page to the Resources documentation ([#1123](https://github.com/leboncoin/spark-ios/pull/1123))
- Documented the SegmentedControl row splitting rules ([#1122](https://github.com/leboncoin/spark-ios/pull/1122))

### 🔧 Infrastructure & CI/CD

- Deployed the documentation on published releases instead of pushes to main ([#1118](https://github.com/leboncoin/spark-ios/pull/1118))
- Fixed the `[Unreleased]` compare link and release links order in the update-changelog script ([#1118](https://github.com/leboncoin/spark-ios/pull/1118))

### 🧹 Chores

- Removed trailing commas in array literals ([#1119](https://github.com/leboncoin/spark-ios/pull/1119))

## [2.0.0]

_25/09/2026_

### 💥 Breaking Changes

- Migrated to a monorepo: all components, common, theming, resources and demo sources are now imported in this repository ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Renamed the `Dependencies` folder to `Modules` and removed commented-out library products from `Package.swift` ([#1117](https://github.com/leboncoin/spark-ios/pull/1117))

### ✨ New Features

#### Iconography
- Updated icons and added iconography assets with generated code ([#1115](https://github.com/leboncoin/spark-ios/pull/1115))
- Added iconography generation scripts and Makefile ([#1115](https://github.com/leboncoin/spark-ios/pull/1115))

#### Tooling
- Added component creation templates and skills ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))

### 📚 Documentation

- Added documentation site with landing page, favicon and fixed images and links ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Added SPM integration guide and removed duplicated per-component setup docs ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Added architecture and contributing docs ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Updated Spark tokens bridge setup documentation ([#1115](https://github.com/leboncoin/spark-ios/pull/1115))

### 🔧 Infrastructure & CI/CD

#### GitHub Actions
- Bumped Xcode to 26.6 and updated default simulator destination to iPhone 17 Pro (iOS 26.5) ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Merged unit and snapshot test jobs into a single test job ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Uploaded xcresult artifact on test job failure ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Installed Sourcery in CI and ran it before build and documentation deployment ([#1116](https://github.com/leboncoin/spark-ios/pull/1116))
- Fixed spark-token folder cleanup in the icon update workflow ([#1115](https://github.com/leboncoin/spark-ios/pull/1115))

#### Tests
- Updated snapshots with the new Xcode configuration ([#1117](https://github.com/leboncoin/spark-ios/pull/1117))

## [1.0.0]

_27/03/2025_

### ✨ New Features

#### TextEditor Component
- Added SwiftUI TextEditor component for multiline text input ([#1106](https://github.com/leboncoin/spark-ios/pull/1106))

#### Stepper Component
- Added Stepper component to the demo app ([#1113](https://github.com/leboncoin/spark-ios/pull/1113))

### 📱 Demo App Improvements

#### Component Demos
- Updated Radio Button demos with enhanced examples ([#1103](https://github.com/leboncoin/spark-ios/pull/1103))
- Added Snackbar presentation demos for both UIKit and SwiftUI ([#1104](https://github.com/leboncoin/spark-ios/pull/1104))

#### Refactoring
- Comprehensive demo app refactoring for better organization and maintainability ([#1112](https://github.com/leboncoin/spark-ios/pull/1112))

### 🐛 Bug Fixes

- Fixed Snackbar demos to ensure proper functionality ([#1105](https://github.com/leboncoin/spark-ios/pull/1105))

### 🔧 Infrastructure & CI/CD

#### GitHub Actions
- Added scheduled action to automatically generate the demo app ([#1102](https://github.com/leboncoin/spark-ios/pull/1102))
- Updated Xcode version for better compatibility ([#1109](https://github.com/leboncoin/spark-ios/pull/1109))
- Updated iPhone simulator and iOS version configurations ([#1111](https://github.com/leboncoin/spark-ios/pull/1111))

<!-- Links -->

[Unreleased]: https://github.com/leboncoin/spark-ios/compare/2.7.0...HEAD

[2.7.0]: https://github.com/leboncoin/spark-ios/compare/2.6.0...2.7.0
[2.6.0]: https://github.com/leboncoin/spark-ios/compare/2.5.0...2.6.0
[2.5.0]: https://github.com/leboncoin/spark-ios/compare/2.4.0...2.5.0
[2.4.0]: https://github.com/leboncoin/spark-ios/compare/2.3.0...2.4.0
[2.3.0]: https://github.com/leboncoin/spark-ios/compare/2.2.1...2.3.0
[2.2.1]: https://github.com/leboncoin/spark-ios/compare/2.2.0...2.2.1
[2.2.0]: https://github.com/leboncoin/spark-ios/compare/2.1.0...2.2.0
[2.1.0]: https://github.com/leboncoin/spark-ios/compare/2.0.0...2.1.0
[2.0.0]: https://github.com/leboncoin/spark-ios/compare/1.0.0...2.0.0
[1.0.0]: https://github.com/leboncoin/spark-ios/compare/0.21.0...1.0.0