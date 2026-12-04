//
//  CardShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentCard

/// Build the code to implement a card from a model.
enum CardShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case variant
        case isHighlighted
        case padding
        case headerPosition
        case isEnabled

        // MARK: - Methods

        func code(_ model: CardShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkCardIntent(.\(model.intent))"
            case .variant: ".sparkCardVariant(.\(model.variant))"
            case .isHighlighted: ".sparkCardIsHighlighted(\(model.isHighlighted))"
            case .padding: ".sparkCardPadding(.\(model.padding))"
            case .headerPosition: ".sparkCardHeaderPosition(.\(model.headerPosition))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: CardShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = [String]()
        switch model.headerType {
        case .text:
            parameters.append("header: \"\(model.header)\"")
        case .custom:
            parameters.append("header: {\n        // Your header\n    }")
        case nil:
            break
        }

        parameters.append("content: {\n        // Your content\n    }")

        if model.isAction {
            parameters.append("action: {\n        // Your action\n    }")
        }

        var code = "SparkCard(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
