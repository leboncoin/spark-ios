//
//  RadioButtonScenario.swift
//  SparkComponentRadioButton
//
//  Created by louis.borlee on 21/10/2024.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation
@testable import SparkComponentRadioButton
@_spi(SI_SPI) @testable import SparkCommonSnapshotTesting

enum RadioButtonScenario: String {
    case testIntents
    case testLayoutsAndAlignments
    case testA11ySizes
    case testExpandedContainer
    case testTapArea

    var configurations: [RadioButtonScenarioConfiguration] {
        switch self {
        case .testIntents:
            return self.createTestIntentsConfigurations()
        case .testLayoutsAndAlignments:
            return self.createTestLayoutsAndAlignmentsConfigurations()
        case .testA11ySizes:
            return self.createTestA11ySizesConfigurations()
        case .testExpandedContainer:
            return self.createTestExpandedContainerConfigurations()
        case .testTapArea:
            return self.createTestTapAreaConfigurations()
        }
    }

    private func createTestIntentsConfigurations() -> [RadioButtonScenarioConfiguration] {
        var configurations = [RadioButtonScenarioConfiguration]()
        let radioButtons = self.createRadioButtonConfigurations()
        for intent in RadioButtonIntent.allCases {
            configurations.append(
                .init(
                    description: "TestIntents",
                    intent: intent,
                    radioButtons: radioButtons,
                    groupLayout: .vertical,
                    labelAlignment: .trailing,
                    hasExpendedContainer: false,
                    showTapArea: false,
                    modes: [.light],
                    sizes: [.medium]
                )
            )
        }
        return configurations
    }

    private func createTestLayoutsAndAlignmentsConfigurations() -> [RadioButtonScenarioConfiguration] {
        var configurations = [RadioButtonScenarioConfiguration]()
        let radioButtons = self.createRadioButtonConfigurations(highlightIsSelected: true)
        for groupLayout in [RadioButtonGroupLayout.horizontal, .vertical] {
            for labelAlignment in [RadioButtonLabelAlignment.leading, .trailing] {
                configurations.append(
                    .init(
                        description: "TestLayoutsAndAlignments",
                        intent: .main,
                        radioButtons: radioButtons,
                        groupLayout: groupLayout,
                        labelAlignment: labelAlignment,
                        hasExpendedContainer: false,
                        showTapArea: false,
                        modes: [.dark],
                        sizes: [.medium]
                    )
                )
            }
        }
        return configurations
    }

    private func createTestA11ySizesConfigurations() -> [RadioButtonScenarioConfiguration] {
        var configurations = [RadioButtonScenarioConfiguration]()
        let radioButtons = self.createRadioButtonConfigurations()
        for groupLayout in [RadioButtonGroupLayout.horizontal, .vertical] {
            configurations.append(
                .init(
                    description: "TestA11ySizes",
                    intent: .danger,
                    radioButtons: radioButtons,
                    groupLayout: groupLayout,
                    labelAlignment: .trailing,
                    hasExpendedContainer: false,
                    showTapArea: false,
                    modes: [.light],
                    sizes: [.extraSmall, .extraExtraExtraLarge]
                )
            )
        }
        return configurations
    }

    private func createTestExpandedContainerConfigurations() -> [RadioButtonScenarioConfiguration] {
        var configurations = [RadioButtonScenarioConfiguration]()
        let radioButtons = self.createRadioButtonConfigurations()
        for groupLayout in [RadioButtonGroupLayout.horizontal, .vertical] {
            configurations.append(
                .init(
                    description: "TestExpandedContainer",
                    intent: .main,
                    radioButtons: radioButtons,
                    groupLayout: groupLayout,
                    labelAlignment: .leading,
                    hasExpendedContainer: true,
                    showTapArea: false,
                    modes: [.light],
                    sizes: [.medium]
                )
            )
        }
        return configurations
    }

    private func createTestTapAreaConfigurations() -> [RadioButtonScenarioConfiguration] {
        var configurations = [RadioButtonScenarioConfiguration]()
        let radioButtons = self.createRadioButtonConfigurations()
        for groupLayout in [RadioButtonGroupLayout.horizontal, .vertical] {
            for labelAlignment in [RadioButtonLabelAlignment.leading, .trailing] {
                configurations.append(
                    .init(
                        description: "TestTapArea",
                        intent: .main,
                        radioButtons: radioButtons,
                        groupLayout: groupLayout,
                        labelAlignment: labelAlignment,
                        hasExpendedContainer: false,
                        showTapArea: true,
                        modes: [.light],
                        sizes: [.extraExtraExtraLarge]
                    )
                )
            }
        }
        return configurations
    }

    private func createRadioButtonConfigurations(highlightIsSelected: Bool = false) -> [RadioButtonScenarioConfiguration.SingleRadioButtonConfiguration] {
        return [
            .init(
                text: "Donec ut quam a lacus vehicula sagittis venenatis eu lacus.",
                isSelected: true,
                isEnabled: true,
                isHighlighted: highlightIsSelected
            ),
            .init(
                text: highlightIsSelected ? "Enabled" : "Enabled + Highlighted",
                isSelected: false,
                isEnabled: true,
                isHighlighted: highlightIsSelected != true
            ),
            .init(
                text: "Disabled",
                isSelected: false,
                isEnabled: false,
                isHighlighted: false
            ),
            .init(
                text: "",
                isSelected: false,
                isEnabled: false,
                isHighlighted: true
            ),
        ]
    }
}
