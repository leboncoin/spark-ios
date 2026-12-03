//
//  StepperScenarioSnapshotTests.swift
//  SparkComponentStepperSnapshotTests
//
//  Created by robin.lemaire on 05/03/2025.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

@testable import SparkComponentStepper
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum StepperScenarioSnapshotTests: String, CaseIterable {
    case testStates
    case testContentResilience
    case testDarkMode
    case testLargeWidth
    case testA11ySizes

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() throws -> [StepperConfigurationSnapshotTests] {
        switch self {
        case .testStates:
            return self.testStates()
        case .testContentResilience:
            return self.testContentResilience()
        case .testDarkMode:
            return self.testDarkMode()
        case .testLargeWidth:
            return self.testLargeWidth()
        case .testA11ySizes:
            return self.testA11ySizes()
        }
    }

    // MARK: - Scenarios

    /// States
    ///
    /// Description: To test all states
    private func testStates() -> [StepperConfigurationSnapshotTests] {
        let states = StepperState.allCases

        return states.map { state -> StepperConfigurationSnapshotTests in
                .init(
                    scenario: self,
                    state: state,
                    contentResilience: .numberOnly,
                    isFullWidth: false
                )
        }
    }

    /// Content Resilience
    ///
    /// Description: To test content resilience
    private func testContentResilience() -> [StepperConfigurationSnapshotTests] {
        let contentResiliences = StepperContentResilience.allCases

        return contentResiliences.map { contentResilience -> StepperConfigurationSnapshotTests in
                .init(
                    scenario: self,
                    state: .enabled,
                    contentResilience: contentResilience,
                    isFullWidth: false
                )
        }
    }

    /// Dark Mode
    ///
    /// Description: To test dark mode
    private func testDarkMode() -> [StepperConfigurationSnapshotTests] {
        let states: [StepperState] = [
            .enabled,
            .disabled
        ]

        return states.map { state -> StepperConfigurationSnapshotTests in
                .init(
                    scenario: self,
                    state: state,
                    contentResilience: .numberOnly,
                    isFullWidth: false,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Large Width
    ///
    /// Description: To test large width
    private func testLargeWidth() -> [StepperConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                state: .enabled,
                contentResilience: .numberOnly,
                isFullWidth: true
            )
        ]
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [StepperConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                state: .enabled,
                contentResilience: .numberOnly,
                isFullWidth: false,
                sizes: Constants.Sizes.all
            )
        ]
    }
}
