//
//  ChipScenarioSnapshotTests.swift
//  SparkComponentChipSnapshotTests
//
//  Created by robin.lemaire on 02/09/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentChip
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum ChipScenarioSnapshotTests: String, CaseIterable {
    case intentsVariantsAndSelection
    case alignmentsAndBadge
    case contents
    case disabled
    case a11ySizes
    case sizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [ChipConfigurationSnapshotTests] {
        return switch self {
        case .intentsVariantsAndSelection: self.intentsVariantsAndSelection()
        case .alignmentsAndBadge: self.alignmentsAndBadge()
        case .contents: self.contents()
        case .disabled: self.disabled()
        case .a11ySizes: self.a11ySizes()
        case .sizes: self.sizes()
        case .documentation: self.documentation()
        }
    }

    // MARK: - Scenarios

    /// IntentsVariantsAndSelection
    ///
    /// Description: To test all intents & variants & isSelected
    ///
    private func intentsVariantsAndSelection() -> [ChipConfigurationSnapshotTests] {
        let intents = ChipIntent.allCases
        let variants = ChipVariant.allCases
        let areSelected = Bool.allCases

        return intents.flatMap { intent in
            variants.flatMap { variant in
                areSelected.map { isSelected in
                        .init(
                            scenario: self,
                            intent: intent,
                            variant: variant,
                            isIcon: true,
                            isSelected: isSelected,
                            modes: Constants.Modes.all
                        )
                }
            }
        }
    }

    /// AlignmentsAndBadge
    ///
    /// Description: To test all alignments & badge
    ///
    private func alignmentsAndBadge() -> [ChipConfigurationSnapshotTests] {
        let alignments = ChipAlignment.allCases
        let areBadge = Bool.allCases

        return alignments.flatMap { alignment in
            areBadge.map { isBadge in
                    .init(
                        scenario: self,
                        alignment: alignment,
                        isIcon: true,
                        isBadge: isBadge
                    )
            }
        }
    }

    /// Contents
    ///
    /// Description: To test content
    ///
    private func contents() -> [ChipConfigurationSnapshotTests] {
        let labels = ChipLabel.allCases
        let areIcon = Bool.allCases
        let areBadge = Bool.allCases

        return labels.flatMap { label in
            areIcon.flatMap { isIcon in
                areBadge.compactMap { isBadge in

                    if label == .withoutText && !isIcon && !isBadge {
                        nil
                    } else {
                        .init(
                            scenario: self,
                            label: label,
                            isIcon: isIcon,
                            isBadge: isBadge
                        )
                    }
                }
            }
        }
    }

    /// Disabled
    ///
    /// Description: To test is disabled
    ///
    private func disabled() -> [ChipConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                isIcon: true,
                isBadge: true,
                isDisabled: true
            )
        ]
    }

    /// A11ySizes
    ///
    /// Description: To test a11y sizes
    ///
    private func a11ySizes() -> [ChipConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                isIcon: true,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// Sizes
    ///
    /// Description: To test all chip sizes
    ///
    private func sizes() -> [ChipConfigurationSnapshotTests] {
        let sizes = ChipSize.allCases

        return sizes.map { size in
            .init(
                scenario: self,
                size: size,
                isIcon: true
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [ChipConfigurationSnapshotTests] {
        var items: [ChipConfigurationSnapshotTests] = []

        // Text only
        let labels = ChipLabel.allCases.filter { $0 != .withoutText }
        items.append(contentsOf: labels.map { label in
            ChipConfigurationSnapshotTests(
                scenario: self,
                label: label,
                documentationName: "with_\(label.documentationName)"
            )
        })

        // Icon
        items.append(.init(
            scenario: self,
            label: .withoutText,
            isIcon: true,
            documentationName: "with_icon"
        ))

        // Icon & Badge
        items.append(.init(
            scenario: self,
            label: .withoutText,
            isIcon: true,
            isBadge: true,
            documentationName: "with_icon_and_extra_content"
        ))

        // Text & Icons
        items.append(.init(
            scenario: self,
            label: .text,
            isIcon: true,
            documentationName: "with_text_and_icon"
        ))

        // All contents
        items.append(.init(
            scenario: self,
            isIcon: true,
            isBadge: true,
            documentationName: "with_text_and_icon_and_extra_content"
        ))

        // Selected
        items.append(.init(
            scenario: self,
            isIcon: true,
            isBadge: true,
            isSelected: true,
            documentationName: "selected"
        ))

        // Disabled
        items.append(.init(
            scenario: self,
            isIcon: true,
            isBadge: true,
            isDisabled: true,
            documentationName: "disabled"
        ))

        // Sizes
        let sizes = ChipSize.allCases
        items.append(contentsOf: sizes.map { size in
            ChipConfigurationSnapshotTests(
                scenario: self,
                size: size,
                isIcon: true,
                documentationName: "with_size_\(size)"
            )
        })

        return items
    }
}
