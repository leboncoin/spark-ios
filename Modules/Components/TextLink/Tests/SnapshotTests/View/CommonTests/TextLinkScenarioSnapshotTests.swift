//
//  TextLinkScenarioSnapshotTests.swift
//  SparkComponentTextLinkSnapshotTests
//
//  Created by robin.lemaire on 28/11/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentTextLink
@_spi(SI_SPI) import SparkComponentTextLinkTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum TextLinkScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testAlignments
    case testTypographies
    case testVariantsAndTexts
    case testImages
    case testTextStyles
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [TextLinkConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testAlignments:
            return self.testAlignments()
        case .testTypographies:
            return self.testTypographies()
        case .testVariantsAndTexts:
            return self.testVariantsAndTexts()
        case .testImages:
            return self.testImages()
        case .testTextStyles:
            return self.testTextStyles()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [TextLinkConfigurationSnapshotTests] {
        let intents = TextLinkTestingIntent.allCases

        return intents.map { intent in
                .init(
                    scenario: self,
                    intent: intent,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Alignments
    ///
    /// Description: To test all alignments
    private func testAlignments() -> [TextLinkConfigurationSnapshotTests] {
        let alignments = TextLinkAlignment.allCases

        return alignments.map { alignment in
                .init(
                    scenario: self,
                    alignment: alignment
                )
        }
    }

    /// Typographies
    ///
    /// Description: To test all typographies
    private func testTypographies() -> [TextLinkConfigurationSnapshotTests] {
        let typographies = TextLinkTypography.allCases

        return typographies.map { typography in
                .init(
                    scenario: self,
                    typography: typography
                )
        }
    }

    /// Variants And Texts
    ///
    /// Description: To test all variants for all texts
    private func testVariantsAndTexts() -> [TextLinkConfigurationSnapshotTests] {
        let variants = TextLinkVariant.allCases
        let texts = TextLinkText.allCases
        let isRanges = Bool.allCases

        return variants.flatMap { variant in
            texts.flatMap { text in
                isRanges.map { isRange in
                        .init(
                            scenario: self,
                            variant: variant,
                            text: text,
                            isRange: isRange
                        )
                }
            }
        }
    }

    /// Images
    ///
    /// Description: To test images
    private func testImages() -> [TextLinkConfigurationSnapshotTests] {
        let isImages = Bool.allCases
        let texts = TextLinkText.allCases

        return isImages.flatMap { isImage in
            texts.map { text in
                    .init(
                        scenario: self,
                        text: text,
                        isImage: isImage
                    )
            }
        }
    }

    /// Text Styles
    ///
    /// Description: To test text style
    private func testTextStyles() -> [TextLinkConfigurationSnapshotTests] {
        var items = [TextLinkConfigurationSnapshotTests]()

        let lines = Bool.allCases
        items.append(contentsOf: lines.map { line in
                .init(
                    scenario: self,
                    text: .sentence,
                    singleLine: line
                )
        })

        let textAlignments = TextLinkTextAlignment.allCases
        items.append(contentsOf: textAlignments.map { textAlignment in
                .init(
                    scenario: self,
                    text: .sentence,
                    textAlignment: textAlignment
                )
        })

        return items
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [TextLinkConfigurationSnapshotTests] {
        var items: [TextLinkConfigurationSnapshotTests] = []

        // Images
        let isImages = Bool.allCases
        items.append(contentsOf: isImages.map { isImage in
                .init(
                    scenario: self,
                    isImage: isImage,
                    documentationName: "_\(isImage ? "with" : "without")_image"
                )
        })

        // Long Text
        items.append(
            .init(
                scenario: self,
                text: .sentence,
                singleLine: false,
                textAlignment: .leading,
                documentationName: "_with_long_text"
            )
        )

        return items
    }
}
