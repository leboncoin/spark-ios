//
//  AwarenessCardScenarioSnapshotTests.swift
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

enum AwarenessCardScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testSubviews
    case testContentTypes
    case testSizesWithSubviews
    case testModes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [AwarenessCardConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testSubviews:
            return self.testSubviews()
        case .testContentTypes:
            return self.testContentTypes()
        case .testSizesWithSubviews:
            return self.testSizesWithSubviews()
        case .testModes:
            return self.testModes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: Test all intent
    ///
    private func testIntents() -> [AwarenessCardConfigurationSnapshotTests] {
        let intents = CardIntent.allCases

        return intents.map { intent in
                .init(
                    scenario: self,
                    intent: intent
                )
        }
    }

    /// Subviews
    ///
    /// Description: Test subviews
    ///
    private func testSubviews() -> [AwarenessCardConfigurationSnapshotTests] {
        let contents = AwarenessCardCardContent.allCases
        let areIcons = Bool.allCases
        let areActions = Bool.allCases

        return contents.flatMap { content in
            areIcons.flatMap { isIcon in
                areActions.map { isAction in
                        .init(
                            scenario: self,
                            content: content,
                            isIcon: isIcon,
                            isAction: isAction
                        )
                }
            }
        }
    }

    /// ContentTypes
    ///
    /// Description: Test all content types
    ///
    private func testContentTypes() -> [AwarenessCardConfigurationSnapshotTests] {
        let contentTypes = AwarenessCardCardContentType.allCases

        return contentTypes.map { contentType in
                .init(
                    scenario: self,
                    content: .all,
                    contentType: contentType
                )
        }
    }

    /// SizesWithSubviews
    ///
    /// Description: Test sizes with all subviews
    ///
    private func testSizesWithSubviews() -> [AwarenessCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .all,
                isIcon: true,
                isAction: true,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// Modes
    ///
    /// Description: Test all modes
    ///
    private func testModes() -> [AwarenessCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .all,
                modes: Constants.Modes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [AwarenessCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .all,
                isAction: true,
                documentationName: "classic"
            )
        ]
    }
}
