//
//  CheckboxShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a checkbox from a model.
enum CheckboxShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isEnabled

        // MARK: - Methods

        func code(_ model: CheckboxShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkCheckboxIntent(.\(model.intent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: CheckboxShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let checkbox = switch model.content {
        case .none:
            "SparkCheckbox(selectionState: $selectionState)"
        case .text:
            "SparkCheckbox(\n    \"\(model.text)\",\n    selectionState: $selectionState\n)"
        case .custom:
            "SparkCheckbox(\n    selectionState: $selectionState,\n    label: {\n        VStack(alignment: .leading) {\n            Text(\"\(model.text)\")\n            Text(\"\(model.secondText)\")\n        }\n    }\n)"
        }

        var code = "// @State var selectionState: CheckboxSelectionState = .\(model.selectionState)\n"
        code += checkbox
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
