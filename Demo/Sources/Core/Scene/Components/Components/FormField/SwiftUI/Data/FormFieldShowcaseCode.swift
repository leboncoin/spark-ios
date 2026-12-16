//
//  FormFieldShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentFormField

/// Build the code to implement a ``SparkFormField`` from a model.
enum FormFieldShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case state
        case isRequired
        case requiredStyle
        case isEnabled

        // MARK: - Methods

        func code(_ model: FormFieldShowcaseModel) -> String {
            return switch self {
            case .state: ".sparkFormFieldState(.\(model.state))"
            case .isRequired: ".sparkFormFieldIsRequired(\(model.isRequired))"
            case .requiredStyle: ".sparkFormFieldRequiredStyle(.\(model.requiredStyle))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: FormFieldShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = [String]()
        if !model.title.isEmpty {
            parameters.append("    title: \"\(model.title)\"")
        }
        if !model.descriptionText.isEmpty {
            parameters.append("    description: \"\(model.descriptionText)\"")
        }
        if !model.helper.isEmpty {
            parameters.append("    helper: \"\(model.helper)\"")
        }
        if model.isCounter, model.componentType.isSecondaryHelper {
            parameters.append("    counter: SparkFormFieldCounter(value: text.count, limit: \(model.counterLimit))")
        }
        if model.isClearButton {
            parameters.append("    clearAction: { text = \"\" }")
        }

        var code = "SparkFormField("
        if !parameters.isEmpty {
            code += "\n" + parameters.joined(separator: ",\n") + "\n"
        }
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
