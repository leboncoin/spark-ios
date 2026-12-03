//
//  ProgressBarScenarioSnapshotTests.swift
//  SparkComponentProgressBarSnapshotTests
//
//  Created by robin.lemaire on 18/10/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

@testable import SparkComponentProgressBar
@_spi(SI_SPI) import SparkCommonSnapshotTesting
import UIKit
import SwiftUI

enum ProgressBarScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testShapesAndA11ySizes
    case testValuesAndA11ySizes
    case documentation

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() -> [ProgressBarConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testShapesAndA11ySizes:
            return self.testShapesAndA11ySizes()
        case .testValuesAndA11ySizes:
            return self.testValuesAndA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [ProgressBarConfigurationSnapshotTests] {
        let intents = ProgressBarIntent.allCases

        return intents.map { intent -> ProgressBarConfigurationSnapshotTests in
            .init(
                scenario: self,
                intent: intent,
                modes: Constants.Modes.all
            )
        }
    }

    /// ShapesAndA11ySizes
    ///
    /// Description: To test all shapes for all a11y sizes
    private func testShapesAndA11ySizes() -> [ProgressBarConfigurationSnapshotTests] {
        let shapes = ProgressBarShape.allCases

        return shapes.map { shape -> ProgressBarConfigurationSnapshotTests in
            .init(
                scenario: self,
                shape: shape,
                sizes: Constants.Sizes.all
            )
        }
    }

    /// ValuesAndA11ySizes
    ///
    /// Description: To test some values for all a11y sizes
    private func testValuesAndA11ySizes() -> [ProgressBarConfigurationSnapshotTests] {
        let valuesPossibilities = [0, 0.3, 0.75, 1]

        return valuesPossibilities.map { value -> ProgressBarConfigurationSnapshotTests in
            .init(
                scenario: self,
                value: value,
                sizes: Constants.Sizes.all
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [ProgressBarConfigurationSnapshotTests] {
        var items: [ProgressBarConfigurationSnapshotTests] = []

        // ProgressBar
        items.append(.init(
            scenario: self,
            documentationName: "default"
        ))

        return items
    }
}
