//
//  BadgeScenarioSnapshotTests.swift
//  SparkComponentBadgeSnapshotTests
//
//  Created by robin.lemaire on 24/10/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentBadge
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum BadgeScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testSizesContentsAndBorders
    case testA11ySizes
    case testAttach
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [BadgeConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testSizesContentsAndBorders:
            return self.testSizesContentsAndBorders()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .testAttach:
            return self.testAttach()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [BadgeConfigurationSnapshotTests] {
        let intents = BadgeIntent.allCases

        return intents.map { intent in
                .init(
                    scenario: self,
                    intent: intent,
                    modes: Constants.Modes.all
                )
        }
    }

    /// SizesContentsAndBorders
    ///
    /// Description: To test all sizes + content + isBorder
    private func testSizesContentsAndBorders() -> [BadgeConfigurationSnapshotTests] {
        let sizes = BadgeSize.allCases
        let contents = BadgeContent.allCases
        let isBorders = Bool.allCases

        return sizes.flatMap { size in
            contents.flatMap { content in
                isBorders.map { isBorder in
                        .init(
                            scenario: self,
                            size: size,
                            content: content,
                            isBorder: isBorder
                        )
                }
            }
        }
    }

    /// A11ySizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [BadgeConfigurationSnapshotTests] {
        let sizes = BadgeSize.allCases

        return sizes.map { size in
                .init(
                    scenario: self,
                    size: size,
                    sizes: Constants.Sizes.all
                )
        }
    }

    /// Attach
    ///
    /// Description: To test attach
    private func testAttach() -> [BadgeConfigurationSnapshotTests] {
        let positions = BadgePosition.allCases

        return positions.map { position in
                .init(
                    scenario: self,
                    attachPosition: position
                )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [BadgeConfigurationSnapshotTests] {
        var items: [BadgeConfigurationSnapshotTests] = []

        // Without Value
        for size in BadgeSize.allCases {
            let content: BadgeContent = .withoutValue
            items.append(.init(
                scenario: self,
                size: size,
                content: content,
                isBorder: false,
                documentationName: "\(content.documentationName)_\(size)"
            ))
        }

        // Value
        for size in BadgeSize.allCases {
            let content: BadgeContent = .value
            items.append(.init(
                scenario: self,
                size: size,
                content: .value,
                isBorder: false,
                documentationName: "\(content.documentationName)_\(size)"
            ))
        }

        // Value + Unit
        let valueUnitContent: BadgeContent = .valueAndUnit
        items.append(.init(
            scenario: self,
            content: valueUnitContent,
            isBorder: false,
            documentationName: "\(valueUnitContent.documentationName)"
        ))

        // Attach
        for position in BadgePosition.allCases {
            let content: BadgeContent = .value
            items.append(.init(
                scenario: self,
                content: content,
                isBorder: false,
                attachPosition: position,
                documentationName: "\(content.documentationName)_attach_\(position)"
            ))
        }

        return items
    }
}
