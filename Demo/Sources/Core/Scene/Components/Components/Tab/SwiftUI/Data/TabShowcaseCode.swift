//
//  TabShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentTab

/// Build the code to implement a tab from a model.
enum TabShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case size
        case apportionsSegmentWidthsByContent
        case isEnabled

        // MARK: - Methods

        func code(_ model: TabShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkTabIntent(.\(model.intent))"
            case .size: ".sparkTabSize(.\(model.size))"
            case .apportionsSegmentWidthsByContent: ".sparkTabApportionsSegmentWidthsByContent(\(model.apportionsSegmentWidthsByContent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: TabShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkTab(selection: $selection) {\n"

        for index in 1...max(model.numberOfItems, 2) {
            let icon = #"Image(systemName: "\#(String.tabRandomSystemImage(at: index - 1))")"#
            let text = "\"Item \(index)\""
            let badge = "SparkBadge(value: \(index * 3))"

            let item = switch (model.contentType, model.isExtraLabel) {
            case (.text, false): "SparkTabItem(tag: \(index), text: \(text))"
            case (.text, true): "SparkTabItem(tag: \(index), text: \(text)) {\n        \(badge)\n    }"
            case (.textAndIcon, false): "SparkTabItem(tag: \(index), text: \(text), icon: \(icon))"
            case (.textAndIcon, true): "SparkTabItem(tag: \(index), text: \(text), icon: \(icon)) {\n        \(badge)\n    }"
            case (.icon, false): "SparkTabItem(tag: \(index), icon: \(icon))"
            case (.icon, true): "SparkTabItem(tag: \(index), icon: \(icon)) {\n        \(badge)\n    }"
            }

            code += "    " + item + "\n"
        }

        code += "}"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
