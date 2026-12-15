---
name: spark-check-before-push
description: Launch some action before create push in git
---

# Check Before Push Skill

## Overview & Prerequisites

This skill verifies and launches some actions before pushing in git, **only for the created/updated files** (`git status` + `git diff main...HEAD --name-only`).

Display a final report grouped by step, with `file_path:line_number` for each result. Do not fix the review findings automatically: list them and ask before applying.

## Steps

### 1. Static checks

- [ ] Check if there is not TODO anymore. If no, display the list of the results.
- [ ] Check if all **public** code are documented. If no, display the list of the results.
- [ ] Check if there is no commented code (except for the documentation). If no, display the list of the result.
- [ ] Copyright line must be present: current year for the new files only, keep the year of the existing files.
- [ ] No empty lines contain whitespace or tabs
- [ ] All class members accessed with `self.`
- [ ] Launch the ```$ swiftlint``` and if necessary ```$ swiftlint --fix``` command line
- [ ] Check Package.swift use remote URL instead of local path

### 2. Tests coverage

For each created/updated **productive** file (`Modules/**/Sources/Core/**/*.swift`) **when it is testable**:

- [ ] Check the matching test file exists with the same nomenclature (`Sources/Core/Enum/Intent.swift` -> `Tests/UnitTests/Enum/IntentTests.swift`, `Type+NameExtension.swift` -> `Type+NameExtensionTests.swift`).
- [ ] Check the new/updated public or internal methods, properties and cases are covered by a test (new enum case, new token value, new state-dependent method, ...).
- [ ] Check the tests use **Swift Testing** (`@Test`, `#expect`), not XCTest.
- [ ] If the SwiftUI view changed visually, check the snapshot tests cover the new configuration.

Files considered **not testable** (skip them, but list them in the report): SwiftUI `View` / `ViewModifier` bodies (covered by snapshots), `AccessibilityIdentifier` constants only, `Documentation.docc`, `Testing/Sourcery.generated.swift`, Demo files, Deprecated files.

Display the list of the missing tests. Run `make test` (or `swift test` from the package folder) for the impacted packages and report the failures.

### 3. Code review as a *Senior iOS Developer*

Review the diff and report the findings (severity: `important` / `nit`):

- [ ] Respect of the architecture (`docs/ARCHITECTURE.md`, `CLAUDE.md`): Token + ViewModifier for SwiftUI components, no new UseCase/Model/ViewModel except for legacy UIKit, no ViewModel/UseCase removed while still used by UIKit.
- [ ] Correctness: logic errors, edge cases (empty, nil, max values, RTL), force unwrap, retain cycles (`[weak self]`), main thread / `@MainActor`, Swift Concurrency and `Sendable` warnings.
- [ ] API design: naming, access level (`public` only when needed, `@_spi(SI_SPI)` when required), breaking changes on public API (must be deprecated, not removed).
- [ ] SwiftUI: correct use of `@State`/`@Binding`/`@Environment`, no unnecessary re-render, values read from `@Environment(\.theme)` tokens (no hardcoded colors, spacings, fonts).
- [ ] Code style: MARKs, `switch` with single `return`, `Extension` suffix on extension files, no duplicated code, readability.
- [ ] Documentation (DocC) and CHANGELOG updated when the public API changes.

### 4. Review as a *QAA*

Review the behaviour from a quality point of view and report the findings:

- [ ] Every configuration (intent, size, state: enabled/disabled/focused/error, ...) is handled and visible in the Demo app.
- [ ] Accessibility: VoiceOver labels/values/traits, accessibility identifiers, Dynamic Type (large sizes), sufficient contrast, hit areas.
- [ ] Light/Dark mode and the different themes.
- [ ] UIKit and SwiftUI parity (legacy components).
- [ ] Regressions: impacted existing components or consumers of the modified code.
- [ ] Propose a short list of manual test scenarios to validate the change.
