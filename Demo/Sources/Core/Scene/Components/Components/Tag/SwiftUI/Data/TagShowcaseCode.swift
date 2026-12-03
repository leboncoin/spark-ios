//
//  TagShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentTag

/// Build the code to implement a tag from a model.
enum TagShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case variant
        case size
        case isHighlighted

        // MARK: - Methods

        func code(_ model: TagShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkTagIntent(.\(model.intent))"
            case .variant: ".sparkTagVariant(.\(model.variant))"
            case .size: ".sparkTagSize(.\(model.size))"
            case .isHighlighted: ".sparkTagIsHighlighted(\(model.isHighlighted))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: TagShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let label = "{\n    Text(\"\(model.text) \") +\n    Text(\"\(model.secondText)\")\n        .foregroundColor(.blue)\n        .italic()\n}"

        var code = switch (model.icon, model.isCustomContent, model.text.isEmpty) {
        case (.some(let icon), true, _):
            "SparkTag(icon: Image(\"\(icon.rawValue)\")) " + label
        case (nil, true, _):
            "SparkTag " + label
        case (.some(let icon), false, false):
            "SparkTag(\n    \"\(model.text)\",\n    icon: Image(\"\(icon.rawValue)\")\n)"
        case (.some(let icon), false, true):
            "SparkTag(icon: Image(\"\(icon.rawValue)\"))"
        case (nil, false, _):
            "SparkTag(\"\(model.text)\")"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
