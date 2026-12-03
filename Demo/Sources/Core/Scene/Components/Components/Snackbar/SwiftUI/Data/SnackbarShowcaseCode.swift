//
//  SnackbarShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSnackbar

/// Build the code to implement a snackbar from a model.
enum SnackbarShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case alignment
        case direction
        case isEnabled

        // MARK: - Methods

        func code(_ model: SnackbarShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkSnackbarIntent(.\(model.intent))"
            case .alignment: ".sparkSnackbarAlignment(.\(model.alignment))"
            case .direction: ".sparkSnackbarDirection(.\(model.direction))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: SnackbarShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let hasTitle = !model.title.isEmpty

        var parameters = [String]()
        if let icon = model.icon {
            parameters.append("Image(\"\(icon.rawValue)\")")
        }

        if !model.isCustomContent {
            if hasTitle {
                parameters.append("title: \"\(model.title)\"")
            }
            parameters.append("description: \"\(model.message)\"")
        }

        parameters.append("isPresented: $isPresented")

        if let autoDismissDelay = model.autoDismissDelay {
            parameters.append("autoDismissDelay: .\(autoDismissDelay)")
        }

        if model.isCustomContent {
            if hasTitle {
                parameters.append("titleLabel: {\n        HStack {\n            Text(\"\(model.title)\")\n            Image(systemName: \"star.fill\")\n        }\n    }")
            }
            parameters.append("descriptionLabel: {\n        HStack {\n            Text(\"\(model.message)\")\n            Image(systemName: \"checkmark\")\n        }\n    }")
        }

        if model.isButton {
            parameters.append("button: {\n        SparkButton(\"\(model.buttonTitle)\") {\n            // Your action\n        }\n    }")
        }

        var code = "VStack {\n    // Your content\n}\n.sparkSnackbar(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
