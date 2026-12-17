//
//  ProgressTrackerSnapshotScenario.swift
//  SparkComponentProgressTrackerSnapshotTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentProgressTracker
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
import UIKit

enum ProgressTrackerSnapshotScenario: String, CaseIterable {
    case testIntents
    case testVariants
    case testIndicatorSizes
    case testIndicatorContents
    case testLabels
    case testSelections
    case testStates
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants
    typealias Configuration = ProgressTrackerSnapshotConfiguration

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    private var orientations: [ProgressTrackerOrientation] {
        ProgressTrackerOrientation.allCases
    }

    // MARK: - Configurations

    func configuration() -> [Configuration] {
        return switch self {
        case .testIntents: self.testIntents()
        case .testVariants: self.testVariants()
        case .testIndicatorSizes: self.testIndicatorSizes()
        case .testIndicatorContents: self.testIndicatorContents()
        case .testLabels: self.testLabels()
        case .testSelections: self.testSelections()
        case .testStates: self.testStates()
        case .testModes: self.testModes()
        case .testA11ySizes: self.testA11ySizes()
        case .documentation: self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: Test all intents for all variants and orientations
    ///
    private func testIntents() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            ProgressTrackerIntent.allCases.flatMap { intent in
                ProgressTrackerVariant.allCases.map { variant in
                    .init(
                        scenario: self,
                        orientation: orientation,
                        intent: intent,
                        variant: variant
                    )
                }
            }
        }
    }

    /// Variants
    ///
    /// Description: Test all variants on dark and light modes
    ///
    private func testVariants() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            ProgressTrackerVariant.allCases.map { variant in
                .init(
                    scenario: self,
                    orientation: orientation,
                    variant: variant,
                    modes: Constants.Modes.all
                )
            }
        }
    }

    /// Indicator sizes
    ///
    /// Description: Test all indicator sizes (vertical only, the horizontal is always large)
    ///
    private func testIndicatorSizes() -> [Configuration] {
        let sizes: [ProgressTrackerIndicatorSize] = [.small, .medium, .large, .custom(48)]

        return sizes.map { size in
            .init(
                scenario: self,
                orientation: .vertical,
                indicatorSize: size
            )
        }
    }

    /// Indicator contents
    ///
    /// Description: Test all indicator contents (spec contents and custom view)
    ///
    private func testIndicatorContents() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            ProgressTrackerSnapshotIndicator.allCases.map { indicator in
                .init(
                    scenario: self,
                    orientation: orientation,
                    indicator: indicator
                )
            }
        }
    }

    /// Labels
    ///
    /// Description: Test all labels (none, text, multiline and custom view)
    ///
    private func testLabels() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            ProgressTrackerSnapshotLabel.allCases.map { label in
                .init(
                    scenario: self,
                    orientation: orientation,
                    label: label
                )
            }
        }
    }

    /// Selections
    ///
    /// Description: Test the first, a middle and the last step selected, and the number of steps
    ///
    private func testSelections() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            [(2, 0), (4, 0), (4, 3), (6, 2)].map { numberOfSteps, selectedIndex in
                .init(
                    scenario: self,
                    orientation: orientation,
                    numberOfSteps: numberOfSteps,
                    selectedIndex: selectedIndex
                )
            }
        }
    }

    /// States
    ///
    /// Description: Test the disabled progress tracker, a disabled step and the hidden separator
    ///
    private func testStates() -> [Configuration] {
        return self.orientations.flatMap { orientation in
            [
                .init(
                    scenario: self,
                    orientation: orientation,
                    isSeparatorHidden: true
                ),
                .init(
                    scenario: self,
                    orientation: orientation,
                    isEnabled: false
                ),
                .init(
                    scenario: self,
                    orientation: orientation,
                    disabledIndex: 0
                )
            ]
        }
    }

    /// Modes
    ///
    /// Description: Test all display modes
    ///
    private func testModes() -> [Configuration] {
        return self.orientations.map { orientation in
            .init(
                scenario: self,
                orientation: orientation,
                modes: Constants.Modes.all
            )
        }
    }

    /// A11ySizes
    ///
    /// Description: Test all accessibility sizes
    ///
    private func testA11ySizes() -> [Configuration] {
        return self.orientations.map { orientation in
            .init(
                scenario: self,
                orientation: orientation,
                sizes: Constants.Sizes.all
            )
        }
    }

    // MARK: - Documentation

    private func documentation() -> [Configuration] {
        var items: [Configuration] = [
            .init(scenario: self, orientation: .horizontal, documentationName: "horizontal"),
            .init(
                scenario: self,
                orientation: .vertical,
                label: .multiline,
                documentationName: "vertical"
            ),
            .init(scenario: self, isSeparatorHidden: true, documentationName: "separator_hidden"),
            .init(scenario: self, indicator: .custom, label: .custom, documentationName: "custom")
        ]

        for intent in ProgressTrackerIntent.allCases {
            items.append(.init(scenario: self, intent: intent, documentationName: "intent_\(intent)"))
        }

        for variant in ProgressTrackerVariant.allCases {
            items.append(.init(scenario: self, variant: variant, documentationName: "variant_\(variant)"))
        }

        let sizes: [(ProgressTrackerIndicatorSize, String)] = [
            (.small, "small"),
            (.medium, "medium"),
            (.large, "large")
        ]
        for (size, name) in sizes {
            items.append(.init(
                scenario: self,
                orientation: .vertical,
                indicatorSize: size,
                documentationName: "size_\(name)"
            ))
        }

        return items
    }
}
