//
//  TabScenarioOtherSnapshotTests.swift
//  SparkComponentTabSnapshotTests
//
//  Created by robin.lemaire on 09/03/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentTab
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum TabScenarioOtherSnapshotTests: String, CaseIterable {
    case testAddSegment
    case testInsertSegment
    case testRemoveSegment

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() -> [TabConfigurationOtherSnapshotTests] {
        switch self {
        case .testAddSegment:
            return self.testAddSegment()
        case .testInsertSegment:
            return self.testInsertSegment()
        case .testRemoveSegment:
            return self.testRemoveSegment()
        }
    }

    // MARK: - Scenarios

    /// Add Segment
    ///
    /// Description: To test addSegment operations
    private func testAddSegment() -> [TabConfigurationOtherSnapshotTests] {
        let contentTypes = TabUIOperationContentType.allCases

        return contentTypes.map { contentType in
            .init(
                scenario: self,
                operation: .addSegment,
                contentType: contentType
            )
        }
    }

    /// Insert Segment
    ///
    /// Description: To test insertSegment operations at different positions
    private func testInsertSegment() -> [TabConfigurationOtherSnapshotTests] {
        let insertPositions = TabUIInsertPosition.allCases

        return insertPositions.map { insertPosition in
            .init(
                scenario: self,
                operation: .insertSegment,
                insertPosition: insertPosition
            )
        }
    }

    /// Remove Segment
    ///
    /// Description: To test removeSegment operations at different positions
    private func testRemoveSegment() -> [TabConfigurationOtherSnapshotTests] {
        let removePositions = TabUIRemovePosition.allCases

        return removePositions.map { removePosition in
            .init(
                scenario: self,
                operation: .removeSegment,
                removePosition: removePosition
            )
        }
    }
}
