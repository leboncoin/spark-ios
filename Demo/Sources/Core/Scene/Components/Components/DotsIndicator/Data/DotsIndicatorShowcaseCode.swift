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
        let position = String(format: "%.2f", model.position)

        var code = "SparkDotsIndicator(\n"
        code += "    numberOfPages: \(model.numberOfPages)"
        if model.isAutomatic {
            code += ",\n    currentPage: $currentPage"
            code += ",\n    interval: .seconds(\(model.autoInterval))"
            code += ",\n    isPaused: \(model.isPaused)"
            code += ",\n    loop: .\(model.loop)"
            if model.isFollowingSwipe {
                code += ",\n    position: \(position)"
            }
        } else if model.isFollowingSwipe {
            code += ",\n    position: \(position)"
        } else {
            let currentPage = model.isInteractive ? "$currentPage" : "\(model.currentPage)"
            code += ",\n    currentPage: \(currentPage)"
        }
        code += "\n)"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
