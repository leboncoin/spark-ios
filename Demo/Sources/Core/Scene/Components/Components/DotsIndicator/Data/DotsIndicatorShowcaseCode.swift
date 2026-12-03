//
//  DotsIndicatorShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// Build the code to implement a dots indicator from a model.
enum DotsIndicatorShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case size
        case intent
        case isEnabled

        // MARK: - Methods

        func code(_ model: DotsIndicatorShowcaseModel) -> String {
            return switch self {
            case .size: ".sparkDotsIndicatorSize(.\(model.size))"
            case .intent: ".sparkDotsIndicatorIntent(.\(model.intent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: DotsIndicatorShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let currentPage = model.isInteractive ? "$currentPage" : "\(model.currentPage)"

        var code = "SparkDotsIndicator(\n"
        code += "    numberOfPages: \(model.numberOfPages),\n"
        code += "    currentPage: \(currentPage)\n"
        code += ")"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
