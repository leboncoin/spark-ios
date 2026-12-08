//
//  RadioCardShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a radio card group from a model.
enum RadioCardShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case orientation
        case isRadioButtonHidden
        case isEnabled

        // MARK: - Methods

        func code(_ model: RadioCardShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkRadioButtonIntent(.\(model.intent))"
            case .orientation: ".sparkRadioCardOrientation(.\(model.orientation))"
            case .isRadioButtonHidden: ".sparkRadioCardIsRadioButtonHidden(\(model.isRadioButtonHidden))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: RadioCardShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let cards = model.tags.map { tag in
            guard !model.isSlot else {
                var card = "    SparkRadioCard(tag: \(tag)) {\n"
                card += "        HStack {\n"
                card += "            Image(systemName: \"\(model.icon(tag: tag))\")\n"
                card += "            Text(\"\(model.title(tag: tag))\")\n"
                card += "        }\n"
                card += "    }"
                if !model.isEnabled(tag: tag) {
                    card += "\n    .disabled(true)"
                }
                return card
            }

            var parameters = ["tag: \(tag)", "title: \"\(model.title(tag: tag))\""]
            if let description = model.description(tag: tag) {
                parameters.append("description: \"\(description)\"")
            }

            var card = "    SparkRadioCard(\n"
            card += parameters.map { "        " + $0 }.joined(separator: ",\n")
            card += "\n    )"
            if model.isAddon {
                card += " {\n        Image(systemName: \"\(model.icon(tag: tag))\")\n    }"
            }
            if !model.isEnabled(tag: tag) {
                card += "\n    .disabled(true)"
            }
            return card
        }

        var code = "// @State var selection: Int = 0\n"
        code += "SparkRadioCardGroup(selection: $selection) {\n"
        code += cards.joined(separator: "\n")
        code += "\n}"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
