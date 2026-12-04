//
//  ButtonShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentButton

/// Build the code to implement a button from a model.
enum ButtonShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case appearance
        case intent
        case variant
        case shape
        case size
        case alignment
        case contentVisibility
        case isLoading
        case maxWidth
        case hasFeedback
        case removeStyles
        case isEnabled

        // MARK: - Methods

        func code(_ model: ButtonShowcaseModel) -> String {
            return switch self {
            case .appearance: ".sparkButtonAppearance(.\(model.appearance ?? .default))"
            case .intent: ".sparkButtonIntent(.\(model.intent))"
            case .variant: ".sparkButtonVariant(.\(model.variant))"
            case .shape: ".sparkButtonShape(.\(model.shape))"
            case .size: ".sparkButtonSize(.\(model.size))"
            case .alignment: ".sparkButtonAlignment(.\(model.alignment))"
            case .contentVisibility: ".sparkButtonContentVisibility(.\(model.contentVisibility))"
            case .isLoading: ".sparkButtonIsLoading(\(model.isLoading))"
            case .maxWidth: ".sparkButtonMaxWidth(\(model.isFullWidth ? ".infinity" : "nil"))"
            case .hasFeedback: ".sparkButtonHasFeedback(\(model.hasFeedback))"
            case .removeStyles: ".sparkButtonRemoveStyles(\(model.removeStyles))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ButtonShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let title = "\"\(model.title)\""
        let image = "Image(\"\(model.icon.rawValue)\")"

        let content = model.isMenu
            ? " {\n    Button(\"Edit\") { }\n    Button(\"Delete\") { }\n}"
            : " {\n    // Your action\n}"

        var code = switch model.contentType {
        case .title: "SparkButton(\(title))"
        case .titleAndImage: "SparkButton(\n    \(title),\n    image: \(image)\n)"
        case .image: "SparkButton(\(image))"
        }
        code += content

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
