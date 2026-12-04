//
//  RatingDisplayScenarioSnapshotTests.swift
//  SparkComponentRatingDisplaySnapshotTests
//
//  Created by robin.lemaire on 12/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentRating
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum RatingDisplayScenarioSnapshotTests: String, CaseIterable {
    case testSizes
    case testStarsAndValues
    case testContents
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

    func configuration() -> [RatingDisplayConfigurationSnapshotTests] {
        switch self {
        case .testSizes:
            return self.testSizes()
        case .testStarsAndValues:
            return self.testStarsAndValues()
        case .testContents:
            return self.testContents()
        case .testModes:
            return self.testModes()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Sizes
    ///
    /// Description: To test all sizes
    private func testSizes() -> [RatingDisplayConfigurationSnapshotTests] {
        let sizes = RatingDisplaySize.allCases
        let contents = RatingDisplayContent.allCases

        return sizes.flatMap { size in
            contents.map { content in
                    .init(
                        scenario: self,
                        size: size,
                        content: content
                    )
            }
        }
    }

    /// Stars And Values
    ///
    /// Description: To test all stars with all values
    private func testStarsAndValues() -> [RatingDisplayConfigurationSnapshotTests] {
        let stars = RatingDisplayStars.allCases
        let values = RatingValues.allCases

        return stars.flatMap { stars in
            values.map { value in
                    .init(
                        scenario: self,
                        stars: stars,
                        value: value
                    )
            }
        }
    }

    /// Contents
    ///
    /// Description: To test all content
    private func testContents() -> [RatingDisplayConfigurationSnapshotTests] {
        let contents = RatingDisplayContent.allCases
        let contentTypes = RatingDisplayContentType.allCases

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

    /// Modes
    ///
    /// Description: To test light/dark
    private func testModes() -> [RatingDisplayConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .value,
                modes: Constants.Modes.all
            )
        ]
    }

    /// A11y sizes
    ///
    /// Description: To all a11y sizes
    private func testA11ySizes() -> [RatingDisplayConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .allValues,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [RatingDisplayConfigurationSnapshotTests] {
        var items: [RatingDisplayConfigurationSnapshotTests] = []

        // Default
        items.append(.init(
            scenario: self,
            documentationName: "default"
        ))

        // One Star
        items.append(.init(
            scenario: self,
            stars: .one,
            documentationName: "one_star"
        ))

        // Small size
        items.append(.init(
            scenario: self,
            size: .small,
            documentationName: "small_size"
        ))

        // All contents with documentationName
        let contents = RatingDisplayContent.allCases.filter { $0 != .none }
        let contentTypes = RatingDisplayContentType.allCases
        items.append(contentsOf: contents.flatMap { content in
            contentTypes.map { contentType in

                let documentationName = [content.documentationName, contentType.documentationName]
                    .compactMap { $0 }
                    .joined(separator: "_")

                return RatingDisplayConfigurationSnapshotTests(
                    scenario: self,
                    content: content,
                    contentType: contentType,
                    documentationName: documentationName
                )
            }
        })

        return items
    }
}
