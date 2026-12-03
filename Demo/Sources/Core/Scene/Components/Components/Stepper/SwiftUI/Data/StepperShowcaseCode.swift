//
//  StepperShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentStepper

/// Build the code to implement a stepper from a model.
enum StepperShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case contextAccessibilityLabel
        case incrementAccessibilityLabel
        case decrementAccessibilityLabel
        case isEnabled

        // MARK: - Methods

        func code(_ model: StepperShowcaseModel) -> String {
            return switch self {
            case .contextAccessibilityLabel: ".contextAccessibilityLabel(\"\(model.contextAccessibilityLabel)\")"
            case .incrementAccessibilityLabel: ".incrementAccessibilityLabel(\"\(model.incrementAccessibilityLabel)\")"
            case .decrementAccessibilityLabel: ".decrementAccessibilityLabel(\"\(model.decrementAccessibilityLabel)\")"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: StepperShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let bounds = model.bounds

        var parameters = [String]()
        parameters.append("value: $value")
        parameters.append("in: \(bounds.lowerBound)...\(bounds.upperBound)")
        parameters.append("step: \(model.step)")

        switch model.format {
        case .percent:
            parameters.append("format: .percent")
        case .currency:
            parameters.append(#"format: .currency(code: "EUR")"#)
        case nil:
            break
        }

        var code = "SparkStepper(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        // The accessibility labels modifiers are on the SparkStepper (before the theme)
        for modifier in modifiers where modifier != .isEnabled {
            code += "\n" + modifier.code(model)
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers where modifier == .isEnabled {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
