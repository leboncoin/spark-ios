//
//  AwarenessCardShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentCard

/// Build the code to implement an awareness card from a model.
enum AwarenessCardShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case isEnabled

        // MARK: - Methods

        func code(_ model: AwarenessCardShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkCardIntent(.\(model.intent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: AwarenessCardShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var parameters = [String]()

        if let icon = model.icon {
            parameters.append("icon: Image(\"\(icon.rawValue)\")")
        }

        let isTitle = model.contentType != .description
        let isDescription = model.contentType != .title

        if isTitle {
            parameters.append(
                model.isCustomContent ?
                Self.labelCode(name: "titleLabel", text: model.title, secondText: model.titleSecondText) :
                "title: \"\(model.title)\""
            )
        }

        if isDescription {
            parameters.append(
                model.isCustomContent ?
                Self.labelCode(name: "descriptionLabel", text: model.description, secondText: model.descriptionSecondText) :
                "description: \"\(model.description)\""
            )
        }

        if let action = model.action {
            let actionCode = switch action {
            case .button: "SparkButton(\"Take Action\") {"
            case .textLink: "SparkTextLink(\"Learn More\") {"
            }
            parameters.append("actionLabel: {\n        \(actionCode)\n            // Your action\n        }\n    }")
        }

        var code = "SparkAwarenessCard(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }

    private static func labelCode(name: String, text: String, secondText: String) -> String {
        var code = "\(name): {\n"
        code += "        VStack(alignment: .leading) {\n"
        code += "            Text(\"\(text)\")\n"
        code += "            Text(\"\(secondText)\")\n"
        code += "                .bold()\n"
        code += "        }\n"
        code += "    }"
        return code
    }
}
