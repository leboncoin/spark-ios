//
//  SparkFormFieldScenarioSnapshotTests.swift
//  SparkComponentFormFieldSnapshotTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentFormField
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import UIKit

enum SparkFormFieldScenarioSnapshotTests: String, CaseIterable {
    case testStates
    case testTitles
    case testDescriptions
    case testHelpers
    case testCounter
    case testRequired
    case testClearButton
    case testDisabled
    case testModes
    case testA11ySizes
    case testInits
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants
    typealias Text = SparkFormFieldTextSnapshotTests

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    // swiftlint:disable:next cyclomatic_complexity
    func configuration() -> [SparkFormFieldConfigurationSnapshotTests] {
        return switch self {
        case .testStates: self.testStates()
        case .testTitles: self.testTitles()
        case .testDescriptions: self.testDescriptions()
        case .testHelpers: self.testHelpers()
        case .testCounter: self.testCounter()
        case .testRequired: self.testRequired()
        case .testClearButton: self.testClearButton()
        case .testDisabled: self.testDisabled()
        case .testModes: self.testModes()
        case .testA11ySizes: self.testA11ySizes()
        case .testInits: self.testInits()
        case .documentation: self.documentation()
        }
    }

    // MARK: - Scenarios

    /// States
    ///
    /// Description: Test all the states (helper color and image)
    ///
    private func testStates() -> [SparkFormFieldConfigurationSnapshotTests] {
        return FormFieldState.allCases.map { state in
            .init(
                scenario: self,
                state: state,
                description: .short
            )
        }
    }

    /// Titles
    ///
    /// Description: Test the title resilience (none, short, long) with a clear button
    ///
    private func testTitles() -> [SparkFormFieldConfigurationSnapshotTests] {
        return Text.allCases.map { title in
            .init(
                scenario: self,
                title: title,
                isRequired: true,
                isClearButton: true
            )
        }
    }

    /// Descriptions
    ///
    /// Description: Test the description resilience (none, short, long)
    ///
    private func testDescriptions() -> [SparkFormFieldConfigurationSnapshotTests] {
        return Text.allCases.map { description in
            .init(
                scenario: self,
                description: description
            )
        }
    }

    /// Helpers
    ///
    /// Description: Test the helper resilience (none, short, long) with a counter and an error state
    ///
    private func testHelpers() -> [SparkFormFieldConfigurationSnapshotTests] {
        return Text.allCases.map { helper in
            .init(
                scenario: self,
                state: .error,
                helper: helper,
                isCounter: true
            )
        }
    }

    /// Counter
    ///
    /// Description: Test the counter with and without helper
    ///
    private func testCounter() -> [SparkFormFieldConfigurationSnapshotTests] {
        return [Text.none, .short].map { helper in
            .init(
                scenario: self,
                helper: helper,
                isCounter: true
            )
        }
    }

    /// Required
    ///
    /// Description: Test all the required styles with short and long titles
    ///
    private func testRequired() -> [SparkFormFieldConfigurationSnapshotTests] {
        return FormFieldRequiredStyle.allCases.flatMap { requiredStyle in
            [Text.short, .long].map { title in
                .init(
                    scenario: self,
                    title: title,
                    isRequired: true,
                    requiredStyle: requiredStyle
                )
            }
        }
    }

    /// Clear Button
    ///
    /// Description: Test the clear button alone, with a title, a description or both
    ///
    private func testClearButton() -> [SparkFormFieldConfigurationSnapshotTests] {
        let items: [(title: Text, description: Text)] = [
            (.none, .none),
            (.short, .none),
            (.none, .short),
            (.short, .short),
            (.long, .long)
        ]

        return items.map { item in
            .init(
                scenario: self,
                title: item.title,
                description: item.description,
                isClearButton: true
            )
        }
    }

    /// Disabled
    ///
    /// Description: Test the disabled state with all the contents
    ///
    private func testDisabled() -> [SparkFormFieldConfigurationSnapshotTests] {
        return [FormFieldState.default, .error].map { state in
            .init(
                scenario: self,
                state: state,
                description: .short,
                isCounter: true,
                isRequired: true,
                isClearButton: true,
                isEnabled: false
            )
        }
    }

    /// Modes
    ///
    /// Description: Test all the modes with all the contents
    ///
    private func testModes() -> [SparkFormFieldConfigurationSnapshotTests] {
        return [FormFieldState.default, .error].map { state in
            .init(
                scenario: self,
                state: state,
                description: .short,
                isCounter: true,
                isRequired: true,
                isClearButton: true,
                modes: Constants.Modes.all
            )
        }
    }

    /// A11y Sizes
    ///
    /// Description: Test all the accessibility sizes with all the contents
    ///
    private func testA11ySizes() -> [SparkFormFieldConfigurationSnapshotTests] {
        return [Text.short, .long].map { text in
            .init(
                scenario: self,
                state: .error,
                title: text,
                description: text,
                helper: text,
                isCounter: true,
                isRequired: true,
                isClearButton: true,
                sizes: Constants.Sizes.all
            )
        }
    }

    /// Inits
    ///
    /// Description: Test all the String and slot inits (every combination of title, description, helper and counter)
    ///
    private func testInits() -> [SparkFormFieldConfigurationSnapshotTests] {
        let texts: [Text] = [.none, .short]

        return [SparkFormFieldInitTypeSnapshotTests.string, .slot].flatMap { initType in
            texts.flatMap { title in
                texts.flatMap { description in
                    texts.flatMap { helper in
                        [false, true].compactMap { isCounter -> SparkFormFieldConfigurationSnapshotTests? in
                            // No String init without any String or counter
                            if initType == .string, title == .none, description == .none, helper == .none, !isCounter {
                                return nil
                            }

                            return .init(
                                scenario: self,
                                initType: initType,
                                title: title,
                                description: description,
                                helper: helper,
                                isCounter: isCounter,
                                isClearButton: true,
                                modes: [.light],
                                sizes: [.medium]
                            )
                        }
                    }
                }
            }
        }
    }

    // MARK: - Documentation

    private func documentation() -> [SparkFormFieldConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                description: .short,
                helper: .none,
                documentationName: ""
            ),
            .init(
                scenario: self,
                documentationName: "helper"
            ),
            .init(
                scenario: self,
                isCounter: true,
                documentationName: "counter"
            ),
            .init(
                scenario: self,
                isClearButton: true,
                documentationName: "clear_button"
            ),
            .init(
                scenario: self,
                description: .short,
                isCounter: true,
                isRequired: true,
                isClearButton: true,
                documentationName: "full"
            )
        ]
    }
}
