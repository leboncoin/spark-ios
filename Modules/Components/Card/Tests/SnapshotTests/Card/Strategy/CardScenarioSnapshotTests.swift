//
//  CardScenarioSnapshotTests.swift
//  SparkComponentCardSnapshotTests
//
//  Created by robin.lemaire on 01/12/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentCard
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum CardScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testVariants
    case testPaddingsAndHeaderPositions
    case testHighlighted
    case testDisabled
    case testElevation
    case testHeaders
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    static var uiKitAllCases: [Self] = Self.allCases.filter { $0 != .testElevation }

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [CardConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testVariants:
            return self.testVariants()
        case .testPaddingsAndHeaderPositions:
            return self.testPaddingsAndHeaderPositions()
        case .testHighlighted:
            return self.testHighlighted()
        case .testDisabled:
            return self.testDisabled()
        case .testElevation:
            return self.testElevation()
        case .testHeaders:
            return self.testHeaders()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: Test all intent
    ///
    private func testIntents() -> [CardConfigurationSnapshotTests] {
        let intents = CardIntent.allCases

        return intents.map { intent in
                .init(
                    scenario: self,
                    intent: intent,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Variants
    ///
    /// Description: Test all variant
    ///
    private func testVariants() -> [CardConfigurationSnapshotTests] {
        let variants = CardVariant.allCases

        return variants.map { variant in
            .init(
                scenario: self,
                intent: .main,
                variant: variant
            )
        }
    }

    /// PaddingsAndHeaderPositions
    ///
    /// Description: Test all padding for all header position.
    ///
    private func testPaddingsAndHeaderPositions() -> [CardConfigurationSnapshotTests] {
        let paddings = CardPadding.allCases
        let headerPositions = CardHeaderPosition.allCases

        return paddings.flatMap { padding in
            headerPositions.map { headerPosition in
                    .init(
                        scenario: self,
                        padding: padding,
                        headerPosition: headerPosition,
                        headerContentType: .native
                    )
            }
        }
    }

    /// Highlighted
    ///
    /// Description: Test all isHighlighted
    ///
    private func testHighlighted() -> [CardConfigurationSnapshotTests] {
        let variants = CardVariant.allCases
        let isHighlighted = Bool.allCases

        return variants.flatMap { variant in
            isHighlighted.map { isHighlighted in
                    .init(
                        scenario: self,
                        isHighlighted: isHighlighted,
                        variant: variant
                    )
            }
        }
    }

    /// Disabled
    ///
    /// Description: Test with isDisabled
    ///
    private func testDisabled() -> [CardConfigurationSnapshotTests] {
        let isDisabled = Bool.allCases

        return isDisabled.map { isDisabled in
                .init(
                    scenario: self,
                    intent: .main,
                    isDisabled: isDisabled
                )
        }
    }

    /// Elevation
    ///
    /// Description: Test with elevation
    ///
    private func testElevation() -> [CardConfigurationSnapshotTests] {
        let isElevation = Bool.allCases

        return isElevation.map { isElevation in
                .init(
                    scenario: self,
                    isElevation: isElevation
                )
        }
    }

    /// Headers
    ///
    /// Description: Test headers. **SwiftUI only**
    ///
    private func testHeaders() -> [CardConfigurationSnapshotTests] {
        let positions = CardHeaderPosition.allCases
        let types = CardHeaderContentType.allCases
        let variants = CardVariant.allCases

        return positions.flatMap { position in
            types.flatMap { type in
                variants.map { variant in
                        .init(
                            scenario: self,
                            padding: .allAndBottomHeader,
                            variant: variant,
                            headerPosition: position,
                            headerContentType: type
                        )
                }
            }
        }
    }

    /// A11ySizes
    ///
    /// Description: Test all A11Y size
    ///
    private func testA11ySizes() -> [CardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [CardConfigurationSnapshotTests] {
        var items: [CardConfigurationSnapshotTests] = []

        // Classic
        items.append(.init(
            scenario: self,
            documentationName: "classic"
        ))

        // Highlighted
        items.append(.init(
            scenario: self,
            isHighlighted: true,
            documentationName: "with_highlight"
        ))

        // Headers
        let positions = CardHeaderPosition.allCases
        items.append(contentsOf: positions.map { position in
                .init(
                scenario: self,
                headerPosition: position,
                headerContentType: .native,
                documentationName: "with_\(position)_header"
            )
        })

        return items
    }
}
