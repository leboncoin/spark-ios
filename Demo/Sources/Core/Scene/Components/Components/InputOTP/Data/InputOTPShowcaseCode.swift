//
//  InputOTPShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentInputOTP

/// Build the code to implement an input OTP from a model.
enum InputOTPShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case digits
        case codeType
        case onError
        case isEnabled

        // MARK: - Methods

        func code(_ model: InputOTPShowcaseModel) -> String {
            return switch self {
            case .digits: ".sparkInputOTPDigits(.\(model.digits))"
            case .codeType: ".sparkInputOTPCodeType(.\(model.codeType))"
            case .onError: ".sparkInputOTPOnError(\(model.onError))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: InputOTPShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = if model.isCompletion {
            "SparkInputOTP(value: $value) { completedValue in\n    // Your action\n}"
        } else {
            "SparkInputOTP(value: $value)"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
