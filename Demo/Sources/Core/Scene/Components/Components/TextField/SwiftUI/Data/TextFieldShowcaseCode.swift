//
//  TextFieldShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentTextInput

/// Build the code to implement a text field from a model.
enum TextFieldShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isReadOnly
        case isSecure
        case clearMode
        case leftAddonConfiguration
        case rightAddonConfiguration
        case isEnabled

        // MARK: - Methods

        func code(_ model: TextFieldShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkTextFieldIntent(.\(model.intent))"
            case .isReadOnly: ".sparkTextFieldReadOnly(\(model.isReadOnly))"
            case .isSecure: ".sparkTextFieldSecureEntry(\(model.isSecure))"
            case .clearMode: ".sparkTextFieldClearMode(.\(model.clearMode))"
            case .leftAddonConfiguration: ".sparkTextFieldLeftAddonConfiguration(hasPadding: \(model.isLeftAddonPadding), hasSeparator: \(model.isLeftAddonSeparator))"
            case .rightAddonConfiguration: ".sparkTextFieldRightAddonConfiguration(hasPadding: \(model.isRightAddonPadding), hasSeparator: \(model.isRightAddonSeparator))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: TextFieldShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = ["\"\(model.placeholder)\""]

        switch model.contentType {
        case .text:
            parameters.append("text: $text")
        case .number:
            parameters.append("value: $value")
            parameters.append("format: .number")
        case .formattedNumber:
            parameters.append("value: $value")
            parameters.append("formatter: numberFormatter")
        case .currency:
            parameters.append("value: $value")
            parameters.append(#"format: .currency(code: "EUR")"#)
        }

        let sideViews: [(String, TextFieldSideViewContentType)] = [
            ("leftView", model.leftViewContentType),
            ("rightView", model.rightViewContentType),
            ("leftAddon", model.leftAddonContentType),
            ("rightAddon", model.rightAddonContentType)
        ]
        for (name, contentType) in sideViews where !contentType.isEmptyView {
            parameters.append("\(name): {\n        // Your \(contentType.rawValue)\n    }")
        }

        var code = "SparkTextField(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
