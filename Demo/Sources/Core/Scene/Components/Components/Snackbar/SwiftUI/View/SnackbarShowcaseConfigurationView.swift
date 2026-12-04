//
//  SnackbarShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSnackbar

/// The configuration of the playground snackbar.
struct SnackbarShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: SnackbarShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                SnackbarShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        ToggleConfigurationItemView(name: "is inline", isOn: self.$model.isInline)

        EnumConfigurationItemView(
            name: "intent",
            values: SnackbarIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "alignment",
            values: SnackbarAlignment.allCases,
            selectedValue: self.$model.alignment
        )
        EnumConfigurationItemView(
            name: "direction",
            values: SnackbarDirection.allCases,
            selectedValue: self.$model.direction
        )
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)
        TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        TextFieldConfigurationItemView(name: "message", text: self.$model.message)
        ToggleConfigurationItemView(name: "is button", isOn: self.$model.isButton)

        if self.model.isButton {
            TextFieldConfigurationItemView(name: "button title", text: self.$model.buttonTitle)
        }

        if !self.model.isInline {
            OptionalEnumConfigurationItemView(
                name: "auto dismiss delay",
                values: SnackbarAutoDismissDelay.allCases,
                selectedValue: self.$model.autoDismissDelay
            )
        }
    }
}

#Preview {
    SnackbarShowcaseConfigurationView(model: .init())
}
