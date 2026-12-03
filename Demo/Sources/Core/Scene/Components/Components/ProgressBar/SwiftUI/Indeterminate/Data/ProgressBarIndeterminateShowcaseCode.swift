//
//  ProgressBarIndeterminateShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentProgressBar

/// Build the code to implement a indeterminate progress bar from a model.
enum ProgressBarIndeterminateShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case shape

        // MARK: - Methods

        func code(_ model: ProgressBarIndeterminateShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkProgressBarIntent(.\(model.intent))"
            case .shape: ".sparkProgressBarShape(.\(model.shape))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ProgressBarIndeterminateShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkProgressBarIndeterminate(isAnimated: \(model.isAnimated))"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
