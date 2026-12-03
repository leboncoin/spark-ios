//
//  RadioGroupShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a radio group from a model.
enum RadioGroupShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case axis
        case isAnimated
        case isEnabled

        // MARK: - Methods

        func code(_ model: RadioGroupShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkRadioButtonIntent(.\(model.intent))"
            case .axis: ".sparkRadioGroupAxis(.\(model.axis))"
            case .isAnimated: ".sparkRadioButtonIsAnimated(\(model.isAnimated))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: RadioGroupShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let items = model.itemIDs.map { id in
            var parameters = ["id: \(id)"]
            if !model.isCustomContent {
                parameters.append("title: \"\(model.text(id: id))\"")
            }
            if !model.isEnabled(id: id) {
                parameters.append("isEnabled: false")
            }

            var item = "        RadioGroupItem(\n"
            if model.isCustomContent {
                parameters.append("label: {\n                Text(\"\(model.text(id: id))\")\n            }")
            }
            item += parameters.map { "            " + $0 }.joined(separator: ",\n")
            item += "\n        )"
            return item
        }

        let selectedID = model.selectedID.map { "\($0)" } ?? "nil"
        var code = "// @State var selectedID: Int? = \(selectedID)\n"
        code += "SparkRadioGroup(\n"
        code += "    selectedID: $selectedID,\n"
        code += "    items: [\n"
        code += items.joined(separator: ",\n")
        code += "\n    ]\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
