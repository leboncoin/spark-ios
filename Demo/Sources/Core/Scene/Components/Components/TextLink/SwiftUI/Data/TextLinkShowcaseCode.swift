//
//  TextLinkShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentTextLink

/// Build the code to implement a text link from a model.
enum TextLinkShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case alignment
        case highlightRange
        case intent
        case typography
        case variant
        case isEnabled

        // MARK: - Methods

        func code(_ model: TextLinkShowcaseModel) -> String {
            return switch self {
            case .alignment: ".sparkTextLinkAlignment(.\(model.alignment))"
            case .highlightRange: ".sparkTextLinkHighlightRange(\(Self.highlightRangeCode(model)))"
            case .intent: ".sparkTextLinkIntent(\(Self.intentCode(model)))"
            case .typography: ".sparkTextLinkTypography(.\(model.typography))"
            case .variant: ".sparkTextLinkVariant(.\(model.variant))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }

        // MARK: - Private Methods

        private static func highlightRangeCode(_ model: TextLinkShowcaseModel) -> String {
            guard let range = model.highlightRange else {
                return "nil"
            }

            return "NSRange(location: \(range.location), length: \(range.length))"
        }

        private static func intentCode(_ model: TextLinkShowcaseModel) -> String {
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
    }

    // MARK: - Methods

    static func code(
        _ model: TextLinkShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = ["\"\(model.displayedText)\""]

        if let icon = model.icon {
            parameters.append("image: Image(\"\(icon.rawValue)\")")
        }

        parameters.append("action: {\n        // Your action\n    }")

        var code = "SparkTextLink(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
