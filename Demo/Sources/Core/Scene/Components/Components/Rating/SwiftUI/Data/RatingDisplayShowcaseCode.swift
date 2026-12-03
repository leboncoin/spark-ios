//
//  RatingDisplayShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentRating

/// Build the code to implement a rating display from a model.
enum RatingDisplayShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case stars
        case size

        // MARK: - Methods

        func code(_ model: RatingDisplayShowcaseModel) -> String {
            return switch self {
            case .stars: ".sparkRatingDisplayStars(.\(model.stars))"
            case .size: ".sparkRatingDisplaySize(.\(model.size))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: RatingDisplayShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = ["value: \(model.value)"]
        var labels = [String]()

        if !model.valueText.isEmpty {
            let isOnlyValue = model.countText.isEmpty && model.additionalText.isEmpty
            let texts = [
                (isOnlyValue ? "text" : "valueText", isOnlyValue ? "label" : "valueLabel", model.valueText),
                ("countText", "countLabel", model.countText),
                ("additionalText", "additionalLabel", model.additionalText)
            ].filter { !$0.2.isEmpty }

            for (textName, labelName, text) in texts {
                if model.isCustomContent {
                    labels.append("\(labelName): {\n        Label(\"\(text)\", systemImage: \"star.bubble\")\n    }")
                } else {
                    parameters.append("\(textName): \"\(text)\"")
                }
            }
        }

        parameters += labels

        var code: String
        if parameters.count == 1 {
            code = "SparkRatingDisplay(\(parameters[0]))"
        } else {
            code = "SparkRatingDisplay(\n"
            code += parameters.map { "    " + $0 }.joined(separator: ",\n")
            code += "\n)"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
