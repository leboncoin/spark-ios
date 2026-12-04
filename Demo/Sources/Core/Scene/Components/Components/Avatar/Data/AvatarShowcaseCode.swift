//
//  AvatarShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentAvatar

/// Build the code to implement an avatar from a model.
enum AvatarShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case size
        case actionType
        case isBorder
        case badgeIntent
        case isEnabled

        // MARK: - Methods

        func code(_ model: AvatarShowcaseModel) -> String {
            return switch self {
            case .size: ".sparkAvatarSize(.\(model.size))"
            case .actionType: ".sparkAvatarActionType(.\(model.actionType))"
            case .isBorder: ".sparkAvatarIsBorder(\(model.isBorder))"
            case .badgeIntent: ".sparkBadgeIntent(.\(model.badgeIntent))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: AvatarShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let isUser = model.type == .user

        var parameters = [String]()
        switch model.source {
        case .image:
            parameters.append(isUser ? #"image: Image("avatar")"# : #"image: Image("logo")"#)
        case .url:
            parameters.append(#"url: URL(string: "https://example.com/image.jpg")!"#)
        }

        if isUser {
            parameters.append("placeholder: \"\(model.username)\"")
        }

        if model.isAction {
            parameters.append("action: {\n        // Your action\n    }")
        }

        var code = isUser ? "SparkUserAvatar(\n" : "SparkCompanyAvatar(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        if model.cornerType == .badge {
            code += " {\n    SparkBadge()\n}"
        }

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
