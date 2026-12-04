//
//  SwitchScenarioSnapshotTests.swift
//  SparkComponentSwitchSnapshotTests
//
//  Created by robin.lemaire on 09/10/2024.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

@testable import SparkComponentSwitch
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum SwitchScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testValuesAndStatus
    case testLabelAlignments
    case testIcons
    case testA11ySizes

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() throws -> [SwitchConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testValuesAndStatus:
            return self.testValuesAndStatus()
        case .testLabelAlignments:
            return self.testLabelAlignments()
        case .testIcons:
            return self.testIcons()
        case .testA11ySizes:
            return self.testA11ySizes()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [SwitchConfigurationSnapshotTests] {
        let intents = SwitchIntent.allCases

        return intents.map { intent in
            return .init(
                scenario: self,
                intent: intent,
                value: .activated,
                status: .enabled,
                alignment: .right,
                isIcon: true,
                content: .shortLabel
            )
        }
    }

    /// Values And Status
    ///
    /// Description: To test both values with all status
    private func testValuesAndStatus() -> [SwitchConfigurationSnapshotTests] {
        let values = SwitchValue.allCases
        let statutes = SwitchStatus.allCases

        return values.flatMap { value in
            statutes.map { status in
                return .init(
                    scenario: self,
                    intent: .support,
                    value: value,
                    status: status,
                    alignment: .right,
                    isIcon: true,
                    content: .shortLabel
                )
            }
        }
    }

    /// Label Alignments
    ///
    /// Description: To test label alignement for different length of labels
    private func testLabelAlignments() -> [SwitchConfigurationSnapshotTests] {
        let alignments = SwitchAlignment.allCases
        let contentResiliences = SwitchContentResilience.allCases

        return alignments.flatMap { alignment in
            contentResiliences.map { contentResilience in
                return .init(
                    scenario: self,
                    intent: .support,
                    value: .activated,
                    status: .enabled,
                    alignment: alignment,
                    isIcon: true,
                    content: contentResilience
                )
            }
        }
    }

    /// Icons
    ///
    /// Description: To test with and without icons for dark and light mode
    private func testIcons() -> [SwitchConfigurationSnapshotTests] {
        let isIcons = Bool.allCases
        let modes = Constants.Modes.all

        return isIcons.flatMap { isIcon in
            modes.map { mode in
                return .init(
                    scenario: self,
                    intent: .support,
                    value: .activated,
                    status: .enabled,
                    alignment: .right,
                    isIcon: isIcon,
                    content: .shortLabel,
                    modes: [mode]
                )
            }
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes for different alignements
    private func testA11ySizes() -> [SwitchConfigurationSnapshotTests] {
        let alignments = SwitchAlignment.allCases
        let sizes = Constants.Sizes.all

        return alignments.flatMap { alignment in
            sizes.map { size in
                return .init(
                    scenario: self,
                    intent: .support,
                    value: .activated,
                    status: .enabled,
                    alignment: alignment,
                    isIcon: true,
                    content: .multilineLabel,
                    sizes: [size]
                )
            }
        }
    }
}
