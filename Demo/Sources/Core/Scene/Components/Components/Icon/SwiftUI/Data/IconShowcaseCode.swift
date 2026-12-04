//
//  IconShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentIcon

/// Build the code to implement an icon from a model.
enum IconShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case size

        // MARK: - Methods

        func code(_ model: IconShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkIconIntent(\(Self.intentCode(model)))"
            case .size: ".sparkIconSize(\(Self.sizeCode(model)))"
            }
        }

        // MARK: - Private Methods

        private static func intentCode(_ model: IconShowcaseModel) -> String {
            guard model.intent == .custom else {
                return ".\(model.intent)"
            }

            let token = model.intentCustomColorToken
            let group = switch token {
            case .accent, .accentContainer, .accentVariant: "accent"
            case .main, .mainContainer, .mainVariant: "main"
            case .support, .supportContainer, .supportVariant: "support"
            default: "feedback"
            }
            return ".custom(theme.colors.\(group).\(token.rawValue))"
        }

        private static func sizeCode(_ model: IconShowcaseModel) -> String {
            return switch model.size {
            case .custom: ".custom(\(model.sizeCustomValue))"
            default: ".\(model.size)"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: IconShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkIcon(Image(spark: \\.\(model.icon.rawValue)))"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
