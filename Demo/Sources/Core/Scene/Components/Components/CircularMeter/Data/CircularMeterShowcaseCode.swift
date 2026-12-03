//
//  CircularMeterShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentCircularMeter

/// Build the code to implement a circular meter from a model.
enum CircularMeterShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case size

        // MARK: - Methods

        func code(_ model: CircularMeterShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkCircularMeterIntent(.\(model.intent))"
            case .size: ".sparkCircularMeterSize(.\(model.size))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: CircularMeterShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let value = "value: \(model.value)"
        let icon = "icon: Image(\"\(model.icon.rawValue)\")"
        let valueLabel = "Text(\"\(model.valueText)\")\n        .foregroundStyle(.green)\n        .bold()"
        let contentLabel = "Text(\"\(model.contentText)\")\n        .foregroundStyle(.orange)\n        .italic()"

        var code: String
        switch model.displayType {
        case .text:
            code = switch (model.valueText.isEmpty, model.contentText.isEmpty, model.isCustomContent) {
            case (true, _, _):
                "SparkCircularMeter(\(value))"
            case (false, true, false):
                "SparkCircularMeter(\n    \(value),\n    valueText: \"\(model.valueText)\"\n)"
            case (false, true, true):
                "SparkCircularMeter(\(value)) {\n    " + valueLabel.replacingOccurrences(of: "\n    ", with: "\n") + "\n}"
            case (false, false, false):
                "SparkCircularMeter(\n    \(value),\n    valueText: \"\(model.valueText)\",\n    contentText: \"\(model.contentText)\"\n)"
            case (false, false, true):
                "SparkCircularMeter(\n    \(value),\n    valueLabel: {\n        " + valueLabel.replacingOccurrences(of: "\n", with: "\n    ") + "\n    },\n    contentLabel: {\n        " + contentLabel.replacingOccurrences(of: "\n", with: "\n    ") + "\n    }\n)"
            }

        case .icon:
            code = switch (model.contentText.isEmpty, model.isCustomContent) {
            case (true, _):
                "SparkCircularMeter(\n    \(value),\n    \(icon)\n)"
            case (false, false):
                "SparkCircularMeter(\n    \(value),\n    \(icon),\n    contentText: \"\(model.contentText)\"\n)"
            case (false, true):
                "SparkCircularMeter(\n    \(value),\n    \(icon)\n) {\n    " + contentLabel.replacingOccurrences(of: "\n    ", with: "\n") + "\n}"
            }

        case .image:
            code = "SparkCircularMeter(\n    \(value),\n    image: Image(\"myImage\")\n)"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
