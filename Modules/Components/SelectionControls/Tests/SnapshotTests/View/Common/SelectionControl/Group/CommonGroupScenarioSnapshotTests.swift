//
//  CommonGroupScenarioSnapshotTests.swift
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

enum CommonGroupScenarioSnapshotTests: String, CaseIterable {
    case testStatus
    case testIntents
    case testLabelLengths
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() throws -> [CommonGroupConfigurationSnapshotTests] {
        switch self {
        case .testStatus:
            return self.testStatus()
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

    /// Status
    ///
    /// Description: To test all status
    private func testStatus() -> [CommonGroupConfigurationSnapshotTests] {
        let statutes = CommonStatus.allCases

        return statutes.map { status in
            return .init(
                scenario: self,
                status: status,
                content: .shortLabel,
                axis: .default,
                intent: .default
            )
        }
    }

    /// Intents
    ///
    /// Description: To test all intent
    private func testIntents() -> [CommonGroupConfigurationSnapshotTests] {
        let intents = CheckboxIntent.allCases

        return intents.map { intent in
            return .init(
                scenario: self,
                status: .enabled,
                content: .shortLabel,
                axis: .default,
                intent: intent
            )
        }
    }

    /// Label Lengths
    ///
    /// Description: To test different length of labels
    private func testLabelLengths() -> [CommonGroupConfigurationSnapshotTests] {
        let contentResiliences = CommonGroupContentResilience.allCases
        let axises = CheckboxGroupAxis.allCases

        return contentResiliences.flatMap { contentResilience in
            axises.map { axis in
                return .init(
                    scenario: self,
                    status: .enabled,
                    content: contentResilience,
                    axis: axis,
                    intent: .default
                )
            }
        }
    }

    /// Modes
    ///
    /// Description: To test dark and light mode
    private func testModes() -> [CommonGroupConfigurationSnapshotTests] {
        let modes = ComponentSnapshotTestConstants.Modes.all

        return modes.map { mode in
            return .init(
                scenario: self,
                status: .enabled,
                content: .shortLabel,
                axis: .default,
                intent: .default,
                modes: [mode]
            )
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [CommonGroupConfigurationSnapshotTests] {
        let sizes = ComponentSnapshotTestConstants.Sizes.all

        return sizes.map { size in
            return .init(
                scenario: self,
                status: .enabled,
                content: .shortLabel,
                axis: .default,
                intent: .default,
                sizes: [size]
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [CommonGroupConfigurationSnapshotTests] {
        let contentResiliences = CommonGroupContentResilience.allCases
        let statutes = CommonStatus.allCases

        return contentResiliences.flatMap { contentResilience in
            statutes.map { status in
                return .init(
                    scenario: self,
                    status: status,
                    content: contentResilience,
                    axis: .default,
                    intent: .default,
                    modes: Constants.Modes.all
                )
            }
        }
    }
}
