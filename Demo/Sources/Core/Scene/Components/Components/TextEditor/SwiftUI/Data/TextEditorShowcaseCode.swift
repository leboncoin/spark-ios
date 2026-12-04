//
//  TextEditorShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentTextInput

/// Build the code to implement a text editor from a model.
enum TextEditorShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isReadOnly
        case isEnabled

        // MARK: - Methods

        func code(_ model: TextEditorShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkTextEditorIntent(.\(model.intent))"
            case .isReadOnly: ".sparkTextEditorReadOnly(\(model.isReadOnly))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: TextEditorShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "// @State var text = \"\(model.text)\"\n"
        code += "SparkTextEditor(\n"
        code += "    \"\(model.placeholder)\",\n"
        code += "    text: $text\n"
        code += ")"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
