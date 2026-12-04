//
//  RadioButtonScenarioSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by robin.lemaire on 11/09/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum RadioButtonScenarioSnapshotTests: String, CaseIterable {
    case testValuesAndStatus
    case testIntents
    case testLabelLengths
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() throws -> [RadioButtonConfigurationSnapshotTests] {
        switch self {
        case .testValuesAndStatus:
            return self.testValuesAndStatus()
        case .testIntents:
            return self.testIntents()
        case .testLabelLengths:
            return self.testLabelLengths()
        case .testModes:
            return self.testModes()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Case Iterable

    static func allCases(forDocumentation: Bool = false) -> [Self] {
        forDocumentation ? [.documentation] : Self.allCases.filter { $0 != .documentation }
    }

    // MARK: - Scenarios

    /// Values And Status
    ///
    /// Description: To test both values with all status
    private func testValuesAndStatus() -> [RadioButtonConfigurationSnapshotTests] {
        let values = RadioButtonValue.allCases
        let statutes = CommonStatus.allCases

        return values.flatMap { value in
            statutes.map { status in
                return .init(
                    scenario: self,
                    value: value,
                    status: status,
                    content: .shortLabel,
                    intent: .default
                )
            }
        }
    }

    /// Intents
    ///
    /// Description: To test all intent
    private func testIntents() -> [RadioButtonConfigurationSnapshotTests] {
        let values = RadioButtonValue.allCases
        let intents = RadioButtonIntent.allCases

        return values.flatMap { value in
            intents.map { intent in
                return .init(
                    scenario: self,
                    value: value,
                    status: .enabled,
                    content: .shortLabel,
                    intent: intent
                )
            }
        }
    }

    /// Label Lengths
    ///
    /// Description: To test different length of labels
    private func testLabelLengths() -> [RadioButtonConfigurationSnapshotTests] {
        let contentResiliences = CommonContentResilience.allCases

        return contentResiliences.map { contentResilience in
            return .init(
                scenario: self,
                value: .selected,
                status: .enabled,
                content: contentResilience,
                intent: .default
            )
        }
    }

    /// Modes
    ///
    /// Description: To test dark and light mode
    private func testModes() -> [RadioButtonConfigurationSnapshotTests] {
        let modes = ComponentSnapshotTestConstants.Modes.all

        return modes.map { mode in
            return .init(
                scenario: self,
                value: .selected,
                status: .enabled,
                content: .shortLabel,
                intent: .default,
                modes: [mode]
            )
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [RadioButtonConfigurationSnapshotTests] {
        let sizes = ComponentSnapshotTestConstants.Sizes.all

        return sizes.map { size in
            return .init(
                scenario: self,
                value: .selected,
                status: .enabled,
                content: .multilineLabel,
                intent: .default,
                sizes: [size]
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [RadioButtonConfigurationSnapshotTests] {
        let contentResiliences = CommonContentResilience.allCases
        let values = RadioButtonValue.allCases
        let statutes = CommonStatus.allCases

        return contentResiliences.flatMap { contentResilience in
            values.flatMap { value in
                statutes.map { status in
                    return .init(
                        scenario: self,
                        value: value,
                        status: status,
                        content: contentResilience,
                        intent: .default,
                        modes: Constants.Modes.all
                    )
                }
            }
        }
    }
}
