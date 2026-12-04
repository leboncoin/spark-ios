//
//  SegmentedControlScenarioSnapshotTests.swift
//  SparkComponentSegmentedControlSnapshotTests
//
//  Created by robin.lemaire on 25/06/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentSegmentedControl
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum SegmentedControlScenarioSnapshotTests: String, CaseIterable {
    case testItemsCount
    case testContentTypes
    case testA11ySizes
    case testModes
    case testRowLengths
    case testDisabledItems
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [SegmentedControlConfigurationSnapshotTests] {
        return switch self {
        case .testItemsCount: self.testItemsCount()
        case .testContentTypes: self.testContentTypes()
        case .testA11ySizes: self.testA11ySizes()
        case .testModes: self.testModes()
        case .testRowLengths: self.testRowLengths()
        case .testDisabledItems: self.testDisabledItems()
        case .documentation: self.documentation()
        }
    }

    // MARK: - Scenarios

    /// **Items Count**
    ///
    /// Description: To test all items count.
    ///
    private func testItemsCount() -> [SegmentedControlConfigurationSnapshotTests] {
        let items = SegmentedControlItems.allCases

        return items.map { item in
            .init(
                scenario: self,
                items: item
            )
        }
    }

    /// **Content Types**
    ///
    /// Description: To test all content types.
    ///
    private func testContentTypes() -> [SegmentedControlConfigurationSnapshotTests] {
        let contentTypes = SegmentedControlContentType.allCases

        return contentTypes.map { contentType in
            .init(
                scenario: self,
                contentType: contentType
            )
        }
    }

    /// **A11y sizes**
    ///
    /// Description: To test a11y sizes.
    ///
    private func testA11ySizes() -> [SegmentedControlConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// **Modes**
    ///
    /// Description: To test modes.
    ///
    private func testModes() -> [SegmentedControlConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                modes: Constants.Modes.all
            )
        ]
    }

    /// **Row Lengths**
    ///
    /// Description: To test all row lengths.
    ///
    private func testRowLengths() -> [SegmentedControlConfigurationSnapshotTests] {
        let rowLengths = SegmentedControlRowLength.allCases

        return rowLengths.map { rowLength in
            .init(
                scenario: self,
                items: rowLength.items,
                rowLength: rowLength
            )
        }
    }

    /// **Disabled Items**
    ///
    /// Description: To test the disabled items (selected and unselected) for all content types.
    ///
    private func testDisabledItems() -> [SegmentedControlConfigurationSnapshotTests] {
        let contentTypes = SegmentedControlContentType.allCases

        return contentTypes.map { contentType in
            .init(
                scenario: self,
                contentType: contentType,
                disabledIndexes: [0, 1],
                modes: Constants.Modes.all
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [SegmentedControlConfigurationSnapshotTests] {
        var items: [SegmentedControlConfigurationSnapshotTests] = []

        // All content types with documentationName
        let contentTypes = SegmentedControlContentType.allCases
        items.append(contentsOf: contentTypes.map { contentType in
            SegmentedControlConfigurationSnapshotTests(
                scenario: self,
                contentType: contentType,
                documentationName: contentType.documentationName
            )
        })

        // Some items with documentationName
        let segmentItems = SegmentedControlItems.allCases.filter { $0.documentationName != nil }
        items.append(contentsOf: segmentItems.map { item in
            SegmentedControlConfigurationSnapshotTests(
                scenario: self,
                items: item,
                documentationName: item.documentationName
            )
        })

        return items
    }
}
