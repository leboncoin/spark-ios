//
//  TagScenarioSnapshotTests.swift
//  SparkComponentTagSnapshotTests
//
//  Created by robin.lemaire on 10/10/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

@testable import SparkComponentTag
import UIKit
import SwiftUI
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting

enum TagScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testSizesAndHighlighted
    case testVariantsAndHighlighted
    case testFilledVariantColors
    case testContentResilience
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool) -> [TagConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testSizesAndHighlighted:
            return self.testSizesAndHighlighted()
        case .testVariantsAndHighlighted:
            return self.testVariantsAndHighlighted()
        case .testFilledVariantColors:
            return self.testFilledVariantColors()
        case .testContentResilience:
            return self.testContentResilience()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    ///
    private func testIntents() -> [TagConfigurationSnapshotTests] {
        let intents = TagIntent.allCases

        return intents.map {
            .init(
                scenario: self,
                intent: $0,
                modes: Constants.Modes.all
            )
        }
    }

    /// Sizes And Highlighted
    ///
    /// Description: To test all size & isHighlighted
    ///
    private func testSizesAndHighlighted() -> [TagConfigurationSnapshotTests] {
        let sizes = TagSize.allCases
        let isHighlighteds = Bool.allCases

        return sizes.flatMap { size in
            isHighlighteds.map { isHighlighted in
                    .init(
                        scenario: self,
                        size: size,
                        isHighlighted: isHighlighted,
                        isIcon: false,
                        modes: Constants.Modes.all
                    )
            }
        }
    }

    /// Variants And Highlighted
    ///
    /// Description: To test all variants & isHighlighted
    ///
    private func testVariantsAndHighlighted() -> [TagConfigurationSnapshotTests] {
        let variants = TagVariant.allCases
        let isHighlighteds = Bool.allCases

        return variants.flatMap { variant in
            isHighlighteds.map { isHighlighted in
                    .init(
                        scenario: self,
                        size: .large,
                        variant: variant,
                        isHighlighted: isHighlighted,
                        content: .label,
                        modes: Constants.Modes.all
                    )
            }
        }
    }

    /// Filled Variant Colors
    ///
    /// Description: To test all color for filled variant
    ///
    private func testFilledVariantColors() -> [TagConfigurationSnapshotTests] {
        let intents = TagIntent.allCases

        return intents.map {
            .init(
                scenario: self,
                intent: $0,
                variant: .filled
            )
        }
    }

    /// Content Resilience
    ///
    /// Description: To test content resilience
    ///
    private func testContentResilience() -> [TagConfigurationSnapshotTests] {
        let contents = TagContentResilience.allCases
        let isIcons = Bool.allCases

        return contents.flatMap { content in
            isIcons.map { isIcon in
                guard isIcon || content.text != nil || content == .other else {
                    return nil
                }

                return .init(
                    scenario: self,
                    content: content,
                    isIcon: isIcon
                )
            }
            .compactMap { $0 }
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    ///
    private func testA11ySizes() -> [TagConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [TagConfigurationSnapshotTests] {
        var items: [TagConfigurationSnapshotTests] = []

        // Icon only
        items.append(.init(
            scenario: self,
            content: .withoutLabel,
            isIcon: true,
            documentationName: "with_icon"
        ))

        // Is highlighted
        items.append(.init(
            scenario: self,
            size: .large,
            isHighlighted: true,
            documentationName: "with_is_highlighted"
        ))

        // Label
        items.append(.init(
            scenario: self,
            content: .other,
            isIcon: false,
            documentationName: "with_label"
        ))

        // Label and icon
        items.append(.init(
            scenario: self,
            content: .other,
            isIcon: true,
            documentationName: "with_label_and_icon"
        ))

        // Text
        items.append(.init(
            scenario: self,
            content: .label,
            isIcon: false,
            documentationName: "with_text"
        ))

        // Text and icon
        items.append(.init(
            scenario: self,
            content: .label,
            isIcon: true,
            documentationName: "with_text_and_icon"
        ))

        return items
    }
}
