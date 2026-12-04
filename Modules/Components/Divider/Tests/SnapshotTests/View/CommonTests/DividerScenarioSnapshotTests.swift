//
//  DividerScenarioSnapshotTests.swift
//  SparkComponentDividerSnapshotTests
//
//  Created by robin.lemaire on 18/11/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentDivider
@_spi(SI_SPI) import SparkComponentDividerTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum DividerScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testPositions
    case testContents
    case testSizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [DividerConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testPositions:
            return self.testPositions()
        case .testContents:
            return self.testContents()
        case .testSizes:
            return self.testSizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [DividerConfigurationSnapshotTests] {
        let intents = DividerIntent.allCases

        return intents.map { intent in
                .init(
                    scenario: self,
                    intent: intent,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Positions
    ///
    /// Description: To test all position
    private func testPositions() -> [DividerConfigurationSnapshotTests] {
        let alignments = DividerAlignment.allCases
        let axis = DividerAxis.allCases

        return alignments.flatMap { alignment in
            axis.map { axis in
                    .init(
                        scenario: self,
                        alignment: alignment,
                        axis: axis
                    )
            }
        }
    }

    /// Contents
    ///
    /// Description: To test all contents
    private func testContents() -> [DividerConfigurationSnapshotTests] {
        let contents = DividerContent.allCases

        return contents.map { content in
                .init(
                    scenario: self,
                    content: content,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Sizes
    ///
    /// Description: To test all sizes
    private func testSizes() -> [DividerConfigurationSnapshotTests] {
        let contents = DividerContent.allCases

        return contents.map { content in
                .init(
                    scenario: self,
                    sizes: Constants.Sizes.all
                )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [DividerConfigurationSnapshotTests] {
        var items: [DividerConfigurationSnapshotTests] = []

        // Content
        items.append(contentsOf: DividerContent.allCases.map { content in
            DividerConfigurationSnapshotTests(
                scenario: self,
                content: content,
                documentationName: content.documentationName
            )
        })

        // Alignments
        let alignments: [(DividerAlignment, DividerAxis)] = [
            (.top, .vertical),
            (.trailing, .horizontal)
        ]
        items.append(contentsOf: alignments.map { alignment in
            DividerConfigurationSnapshotTests(
                scenario: self,
                alignment: alignment.0,
                axis: alignment.1,
                documentationName: "alignment_\(alignment.0)"
            )
        })

        // Axis
        items.append(contentsOf: DividerAxis.allCases.map { axis in
            DividerConfigurationSnapshotTests(
                scenario: self,
                alignment: .center,
                axis: axis,
                documentationName: "axis_\(axis)"
            )
        })

        // Intents
        items.append(contentsOf: DividerIntent.allCases.map { intent in
            DividerConfigurationSnapshotTests(
                scenario: self,
                intent: intent,
                documentationName: "intent_\(intent)"
            )
        })

        return items
    }
}
