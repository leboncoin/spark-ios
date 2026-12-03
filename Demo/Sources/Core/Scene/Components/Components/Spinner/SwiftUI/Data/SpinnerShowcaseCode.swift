//
//  SpinnerShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSpinner

/// Build the code to implement a spinner from a model.
enum SpinnerShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case size

        // MARK: - Methods

        func code(_ model: SpinnerShowcaseModel) -> String {
            return switch self {
            case .intent where model.intent == .custom: ".sparkSpinnerIntent(.custom(myColorToken))"
            case .intent: ".sparkSpinnerIntent(.\(model.intent))"
            case .size: ".sparkSpinnerSize(.\(model.size))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: SpinnerShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkSpinner()"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
