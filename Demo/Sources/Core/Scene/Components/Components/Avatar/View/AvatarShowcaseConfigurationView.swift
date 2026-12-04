//
//  AvatarShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentAvatar

/// The configuration of the playground avatar.
struct AvatarShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: AvatarShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                AvatarShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "type",
            values: AvatarType.allCases,
            selectedValue: self.$model.type
        )
        EnumConfigurationItemView(
            name: "source",
            values: AvatarSource.allCases,
            selectedValue: self.$model.source
        )

        if self.model.source == .url {
            ToggleConfigurationItemView(name: "url contains image", isOn: self.$model.urlContainsImage)
        }

        EnumConfigurationItemView(
            name: "size",
            values: AvatarSize.allCases,
            selectedValue: self.$model.size
        )
        OptionalEnumConfigurationItemView(
            name: "corner type",
            values: AvatarCornerType.allCases,
            selectedValue: self.$model.cornerType
        )
        ToggleConfigurationItemView(name: "is action", isOn: self.$model.isAction)

        if self.model.cornerType == .button, self.model.isAction {
            EnumConfigurationItemView(
                name: "action type",
                values: AvatarActionType.allCases,
                selectedValue: self.$model.actionType
            )
        }

        if self.model.cornerType == .badge {
            EnumConfigurationItemView(
                name: "badge intent",
                values: BadgeIntent.allCases,
                selectedValue: self.$model.badgeIntent
            )
        }

        ToggleConfigurationItemView(name: "is border", isOn: self.$model.isBorder)

        if self.model.type == .user {
            TextFieldConfigurationItemView(name: "username", text: self.$model.username)
        }
    }
}

#Preview {
    AvatarShowcaseConfigurationView(model: .init())
}
