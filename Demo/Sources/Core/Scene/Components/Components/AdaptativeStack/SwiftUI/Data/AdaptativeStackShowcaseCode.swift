//
//  AdaptativeStackShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// Build the code to implement an adaptative stack from a model.
enum AdaptativeStackShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case none

        // MARK: - Methods

        func code(_ model: AdaptativeStackShowcaseModel) -> String {
            return switch self {
            case .none: ""
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: AdaptativeStackShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkAdaptiveStack(\n"
        code += "    axis: .\(model.axis.rawValue),\n"
        code += "    alignment: .\(model.alignment.rawValue),\n"
        code += "    spacing: \(Int(model.spacing)),\n"
        code += "    accessibilityAlignment: .\(model.accessibilityAlignment.rawValue),\n"
        code += "    accessibilitySpacing: \(Int(model.accessibilitySpacing))"
        if let showAccessibilityStack = model.showAccessibilityStack {
            code += ",\n    showAccessibilityStack: \(showAccessibilityStack)"
        }
        code += "\n) {\n"
        code += "    Text(\"\(model.text1)\")\n"
        code += "        .font(.title)\n"
        code += "    Text(\"\(model.text2)\")\n"
        code += "    Text(\"\(model.text3)\")\n"
        code += "        .font(.caption)\n"
        code += "}"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
