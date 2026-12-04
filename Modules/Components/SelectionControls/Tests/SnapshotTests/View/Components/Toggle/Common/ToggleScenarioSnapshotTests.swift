//
//  ToggleScenarioSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by robin.lemaire on 11/07/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum ToggleScenarioSnapshotTests: String, CaseIterable {
    case testValuesAndStatus
    case testLabelLengths
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() throws -> [ToggleConfigurationSnapshotTests] {
        switch self {
        case .testValuesAndStatus:
            return self.testValuesAndStatus()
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
    private func testValuesAndStatus() -> [ToggleConfigurationSnapshotTests] {
        let values = ToggleValue.allCases
        let statutes = CommonStatus.allCases

        return values.flatMap { value in
            statutes.map { status in
                return .init(
                    scenario: self,
                    value: value,
                    status: status,
                    content: .shortLabel
                )
            }
        }
    }

    /// Label Lengths
    ///
    /// Description: To test different length of labels
    private func testLabelLengths() -> [ToggleConfigurationSnapshotTests] {
        let contentResiliences = CommonContentResilience.allCases

        return contentResiliences.map { contentResilience in
            return .init(
                scenario: self,
                value: .activated,
                status: .enabled,
                content: contentResilience
            )
        }
    }

    /// Modes
    ///
    /// Description: To test dark and light mode
    private func testModes() -> [ToggleConfigurationSnapshotTests] {
        let modes = ComponentSnapshotTestConstants.Modes.all

        return modes.map { mode in
            return .init(
                scenario: self,
                value: .activated,
                status: .enabled,
                content: .shortLabel,
                modes: [mode]
            )
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [ToggleConfigurationSnapshotTests] {
        let sizes = ComponentSnapshotTestConstants.Sizes.all

        return sizes.map { size in
            return .init(
                scenario: self,
                value: .activated,
                status: .enabled,
                content: .multilineLabel,
                sizes: [size]
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [ToggleConfigurationSnapshotTests] {
        let contentResiliences = CommonContentResilience.allCases
        let values = ToggleValue.allCases
        let statutes = CommonStatus.allCases

        return contentResiliences.flatMap { contentResilience in
            values.flatMap { value in
                statutes.map { status in
                    return .init(
                        scenario: self,
                        value: value,
                        status: status,
                        content: contentResilience,
                        modes: Constants.Modes.all
                    )
                }
            }
        }
    }
}
