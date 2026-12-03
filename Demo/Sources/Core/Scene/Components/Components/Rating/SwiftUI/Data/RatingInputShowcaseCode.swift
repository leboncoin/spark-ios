//
//  RatingInputShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentRating

/// Build the code to implement a rating input from a model.
enum RatingInputShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case isEnabled

        // MARK: - Methods

        func code(_ model: RatingInputShowcaseModel) -> String {
            return switch self {
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: RatingInputShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "@State var value: Double = \(model.value)\n\n"
        code += "SparkRatingInput(value: $value)"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
