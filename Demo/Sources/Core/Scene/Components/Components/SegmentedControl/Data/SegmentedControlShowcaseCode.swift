//
//  SegmentedControlShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSegmentedControl

/// Build the code to implement a segmented control from a model.
enum SegmentedControlShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case rowLength
        case isEnabled

        // MARK: - Methods

        func code(_ model: SegmentedControlShowcaseModel) -> String {
            return switch self {
            case .rowLength: ".sparkSegmentedControlRowLength(\(model.rowLength))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: SegmentedControlShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkSegmentedControl(selection: $selection) {\n"

        for index in 0..<model.numberOfItems {
            var item = Self.item(model, index: index)
            if model.isItemDisabled && index == 1 {
                item += "\n.disabled(true)"
            }
            code += "    " + item.replacingOccurrences(of: "\n", with: "\n    ") + "\n"
        }

        code += "}"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }

    // MARK: - Item

    private static func item(
        _ model: SegmentedControlShowcaseModel,
        index: Int
    ) -> String {
        let text = "\"\(model.text) \(index + 1)\""
        let icon = "Image(\"\(model.icon.rawValue)\")"

        return switch model.contentType {
        case .icon: "SparkSegmentedControlItem(tag: \(index), icon: \(icon))"
        case .iconAndText: "SparkSegmentedControlItem(\n    tag: \(index),\n    text: \(text),\n    icon: \(icon)\n)"
        case .custom: "SparkSegmentedControlItem(tag: \(index)) {\n    VStack {\n        \(icon)\n        Text(\(text))\n    }\n}"
        case .text, .multiple: "SparkSegmentedControlItem(tag: \(index), text: \(text))"
        }
    }
}
