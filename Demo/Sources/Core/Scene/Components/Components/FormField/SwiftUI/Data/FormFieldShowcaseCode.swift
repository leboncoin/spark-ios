//
//  FormFieldShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentFormField

/// Build the code to implement a form field from a model.
enum FormFieldShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case clearButton
        case counter
        case isEnabled

        // MARK: - Methods

        func code(_ model: FormFieldShowcaseModel) -> String {
            return switch self {
            case .clearButton: Self.clearButtonCode(model)
            case .counter: ".counter(on: text, limit: \(model.counterLimit))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }

        private static func clearButtonCode(_ model: FormFieldShowcaseModel) -> String {
            guard let icon = model.clearButtonIcon else {
                return ".clearButton(icon: nil, action: {})"
            }

            var code = ".clearButton(\n"
            if !model.clearButtonTitle.isEmpty {
                code += "    title: \"\(model.clearButtonTitle)\",\n"
            }
            code += "    icon: Image(\"\(icon.rawValue)\"),\n"
            code += "    action: {}\n"
            code += ")"
            return code
        }
    }

    // MARK: - Methods

    static func code(
        _ model: FormFieldShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = ["    theme: theme"]
        if model.feedbackState != .default {
            parameters.append("    feedbackState: .\(model.feedbackState)")
        }
        if !model.title.isEmpty {
            parameters.append("    title: \"\(model.title)\"")
        }
        if !model.helper.isEmpty {
            parameters.append("    helper: \"\(model.helper)\"")
        }
        if let helperIcon = model.helperIcon {
            parameters.append("    helperImage: Image(\"\(helperIcon.rawValue)\")")
        }
        if model.isRequired {
            parameters.append("    isRequired: true")
        }

        var code = "FormFieldView(\n"
        code += parameters.joined(separator: ",\n") + "\n"
        code += ") {\n"
        code += "    " + self.componentCode(model.componentType) + "\n"
        code += "}"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }

    private static func componentCode(_ type: FormFieldComponentType) -> String {
        return switch type {
        case .checkbox: "SparkCheckboxGroup(...)"
        case .radioButton: "SparkRadioGroup(...)"
        case .stepper: "SparkStepper(...)"
        case .textEditor: "SparkTextEditor(...)"
        case .textField: "SparkTextField(...)"
        }
    }
}
