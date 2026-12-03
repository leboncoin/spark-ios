//
//  CheckboxGroupShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a checkbox group from a model.
enum CheckboxGroupShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isEnabled
        case axis

        // MARK: - Methods

        func code(_ model: CheckboxGroupShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkCheckboxIntent(.\(model.intent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            case .axis: ".sparkCheckboxGroupAxis(.\(model.axis))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: CheckboxGroupShowcaseModel,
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

            var item = "        CheckboxGroupItem(\n"
            if model.isCustomContent {
                parameters.append("label: {\n                Text(\"\(model.text(id: id))\")\n            }")
            }
            item += parameters.map { "            " + $0 }.joined(separator: ",\n")
            item += "\n        )"
            return item
        }

        var code = "// @State var selectedIDs: [Int] = \(model.selectedIDs)\n"
        code += "SparkCheckboxGroup(\n"
        code += "    selectedIDs: $selectedIDs,\n"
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
