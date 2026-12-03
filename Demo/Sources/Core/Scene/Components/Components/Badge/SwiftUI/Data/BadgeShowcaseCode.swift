//
//  BadgeShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 26/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentBadge

/// Build the code to implement a badge from a model.
enum BadgeShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case size
        case isBorder

        // MARK: - Methods

        func code(_ model: BadgeShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkBadgeIntent(.\(model.intent))"
            case .size: ".sparkBadgeSize(.\(model.size))"
            case .isBorder: ".sparkBadgeIsBorder(\(model.isBorder))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: BadgeShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var badge = switch (model.isValue, model.unit.isEmpty) {
        case (false, _): "SparkBadge()"
        case (true, true): "SparkBadge(value: \(model.value))"
        case (true, false): "SparkBadge(\n    value: \(model.value),\n    unit: \"\(model.unit)\"\n)"
        }

        var code: String
        if model.isAttached {
            badge = badge.replacingOccurrences(of: "\n", with: "\n        ")
            code = "MyView()\n"
            code += "    .attachSparkBadge(position: .\(model.position)) {\n"
            code += "        " + badge + "\n"
            code += "    }"
        } else {
            code = badge
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
