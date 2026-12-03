//
//  ToggleShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

/// Build the code to implement a toggle from a model.
enum ToggleShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    /// The toggle has no specific modifier.
    enum Modifier: ComponentShowcaseCodeModifier {
        case isEnabled

        // MARK: - Methods

        func code(_ model: ToggleShowcaseModel) -> String {
            return switch self {
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ToggleShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let toggle = switch model.content {
        case .none:
            "SparkToggle(isOn: $isOn)"
        case .text:
            "SparkToggle(\n    \"\(model.text)\",\n    isOn: $isOn\n)"
        case .custom:
            "SparkToggle(\n    isOn: $isOn,\n    label: {\n        VStack(alignment: .leading) {\n            Text(\"\(model.text)\")\n            Text(\"\(model.secondText)\")\n        }\n    }\n)"
        }

        var code = "// @State var isOn: Bool = \(model.isOn)\n"
        code += toggle
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
