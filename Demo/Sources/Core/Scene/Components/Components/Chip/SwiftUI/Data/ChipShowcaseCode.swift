//
//  ChipShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentChip

/// Build the code to implement a chip from a model.
enum ChipShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case variant
        case alignment
        case size
        case isSelected
        case isEnabled

        // MARK: - Methods

        func code(_ model: ChipShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkChipIntent(.\(model.intent))"
            case .variant: ".sparkChipVariant(.\(model.variant))"
            case .alignment: ".sparkChipAlignment(.\(model.alignment))"
            case .size: ".sparkChipSize(.\(model.size))"
            case .isSelected: ".sparkIsSelected(\(model.isSelected))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ChipShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let isIconOnly = !model.isCustomLabel && model.text.isEmpty && model.icon != nil

        var parameters = [String]()
        if !model.isCustomLabel && !isIconOnly {
            parameters.append("\"\(model.text)\"")
        }

        if let icon = model.icon {
            parameters.append("icon: Image(\"\(icon.rawValue)\")")
        }

        if model.isAction {
            parameters.append("action: {\n        // Your action\n    }")
        }

        if model.isCustomLabel {
            parameters.append("label: {\n        Text(\"\(model.text)\")\n    }")
        }

        if model.isExtraContent {
            parameters.append("extraContent: {\n        SparkBadge(value: \(model.badgeValue))\n    }")
        }

        var code = "SparkChip(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
