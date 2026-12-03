//
//  RatingInputScenarioSnapshotTests.swift
//  SparkComponentRatingInputSnapshotTests
//
//  Created by robin.lemaire on 12/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentRating
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum RatingInputScenarioSnapshotTests: String, CaseIterable {
    case testStates
    case testValues
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() -> [RatingInputConfigurationSnapshotTests] {
        switch self {
        case .testStates:
            return self.testStates()
        case .testValues:
            return self.testValues()
        case .testModes:
            return self.testModes()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// States
    ///
    /// Description: To test enabled/disabled & light/dark
    private func testStates() -> [RatingInputConfigurationSnapshotTests] {
        let areDisabled = Bool.allCases

        return areDisabled.map { isDisabled in
                .init(
                    scenario: self,
                    isDisabled: isDisabled
                )
        }
    }

    /// Values
    ///
    /// Description: To test all values
    private func testValues() -> [RatingInputConfigurationSnapshotTests] {
        let values = RatingValues.inputAllCases

        return values.map { value in
                .init(
                    scenario: self,
                    value: value
                )
        }
    }

    /// Modes
    ///
    /// Description: To light/dark
    private func testModes() -> [RatingInputConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                modes: Constants.Modes.all
            )
        ]
    }

    /// A11y sizes
    ///
    /// Description: To all a11y sizes
    private func testA11ySizes() -> [RatingInputConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [RatingInputConfigurationSnapshotTests] {
        var items: [RatingInputConfigurationSnapshotTests] = []

        // Default
        items.append(.init(
            scenario: self,
            documentationName: "default"
        ))

        // Disabled
        items.append(.init(
            scenario: self,
            isDisabled: true,
            documentationName: "disabled"
        ))

        return items
    }
}
