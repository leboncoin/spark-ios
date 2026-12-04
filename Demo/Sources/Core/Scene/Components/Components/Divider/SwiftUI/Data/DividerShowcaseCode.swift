//
//  DividerShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentDivider

/// Build the code to implement a divider from a model.
enum DividerShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case axis
        case alignment

        // MARK: - Methods

        func code(_ model: DividerShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkDividerIntent(.\(model.intent))"
            case .axis: ".sparkDividerAxis(.\(model.axis))"
            case .alignment: ".sparkDividerAlignment(.\(model.alignment))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: DividerShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = switch (model.text.isEmpty, model.isCustomContent) {
        case (true, _): "SparkDivider()"
        case (false, false): "SparkDivider(\"\(model.text)\")"
        case (false, true): "SparkDivider {\n    Text(\"\(model.text) \") +\n    Text(\"\(model.secondText)\")\n        .foregroundColor(.blue)\n        .italic()\n}"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
