//
//  TabScenarioSnapshotTests.swift
//  SparkComponentTabSnapshotTests
//
//  Created by robin.lemaire on 02/03/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentTab
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum TabScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testSizes
    case testApportionsSegmentWidths
    case testContents
    case testSelectedIndex
    case testA11ySizes
    case testModes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [TabConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testSizes:
            return self.testSizes()
        case .testApportionsSegmentWidths:
            return self.testApportionsSegmentWidths()
        case .testContents:
            return self.testContents()
        case .testSelectedIndex:
            return self.testSelectedIndex()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .testModes:
            return self.testModes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [TabConfigurationSnapshotTests] {
        let intents = TabIntent.allCases

        return intents.map { intent in
            .init(
                scenario: self,
                intent: intent,
                content: .allValues,
                modes: Constants.Modes.all
            )
        }
    }

    /// Sizes
    ///
    /// Description: To test all sizes
    private func testSizes() -> [TabConfigurationSnapshotTests] {
        let sizes = TabSize.allCases

        return sizes.map { size in
            .init(
                scenario: self,
                size: size,
                content: .allValues
            )
        }
    }

    /// Apportions Segment Widths
    ///
    /// Description: To test apportionsSegmentWidthsByContent
    private func testApportionsSegmentWidths() -> [TabConfigurationSnapshotTests] {
        let apportionsSegmentWidthsByContents = Bool.allCases

        return apportionsSegmentWidthsByContents.map { apportionsSegmentWidthsByContent in
            .init(
                scenario: self,
                apportionsSegmentWidthsByContent: apportionsSegmentWidthsByContent,
                content: .allValues
            )
        }
    }

    /// Contents
    ///
    /// Description: To test all contents
    private func testContents() -> [TabConfigurationSnapshotTests] {
        let contentTypes = TabContentType.allCases
        let contents = TabContent.allCases

        return contents.flatMap { content in
            contentTypes.map { contentType in
                .init(
                    scenario: self,
                    content: content,
                    contentType: contentType
                )
            }
        }
    }

    /// Selected Index
    ///
    /// Description: To test selectedIndex
    private func testSelectedIndex() -> [TabConfigurationSnapshotTests] {
        let selectedIndices = [-1, 1, 2]

        return selectedIndices.map { selectedIndex in
            .init(
                scenario: self,
                content: .allValues,
                contentType: .text,
                selectedIndex: selectedIndex
            )
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [TabConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .allValues,
                contentType: .text,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// Modes
    ///
    /// Description: To test modes
    private func testModes() -> [TabConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .allValues,
                contentType: .text,
                modes: Constants.Modes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [TabConfigurationSnapshotTests] {
        var items: [TabConfigurationSnapshotTests] = []

        // All contents with documentationName
        let contents = TabContent.allCases.filter { $0.documentationName != nil }
        items.append(contentsOf: contents.map { content in
            TabConfigurationSnapshotTests(
                scenario: self,
                content: content,
                documentationName: content.documentationName
            )
        })

        return items
    }
}
