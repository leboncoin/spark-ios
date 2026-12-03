//
//  RadioButtonShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a radio button from a model.
enum RadioButtonShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isEnabled
        case isAnimated

        // MARK: - Methods

        func code(_ model: RadioButtonShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkRadioButtonIntent(.\(model.intent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            case .isAnimated: ".sparkRadioButtonIsAnimated(\(model.isAnimated))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: RadioButtonShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let radioButton = switch model.content {
        case .none:
            "SparkRadioButton(isSelected: $isSelected)"
        case .text:
            "SparkRadioButton(\n    \"\(model.text)\",\n    isSelected: $isSelected\n)"
        case .custom:
            "SparkRadioButton(\n    isSelected: $isSelected,\n    label: {\n        VStack(alignment: .leading) {\n            Text(\"\(model.text)\")\n            Text(\"\(model.secondText)\")\n        }\n    }\n)"
        }

        var code = "// @State var isSelected: Bool = \(model.isSelected)\n"
        code += radioButton
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
