//
//  SliderShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSlider

/// Build the code to implement a slider from a model.
enum SliderShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isFloatingValueLabel
        case isEnabled

        // MARK: - Methods

        func code(_ model: SliderShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkSliderIntent(.\(model.intent))"
            case .isFloatingValueLabel: ".sparkSliderIsFloatingValueLabel(\(model.isFloatingValueLabel))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: SliderShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = [
            "value: $value",
            "in: \(model.minValueText)...\(model.maxValueText)"
        ]

        if model.isStep {
            parameters.append("step: \(model.step)")
        }

        if !model.title.isEmpty {
            parameters.append("title: \"\(model.title)\"")
        }

        if model.isValueLabel {
            parameters.append("valueText: \"\(model.valueText)\"")
        }

        if model.isRangeValuesLabel {
            parameters.append("minValueText: \"\(model.minValueText)\"")
            parameters.append("maxValueText: \"\(model.maxValueText)\"")
        }

        var code = "SparkSlider(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
