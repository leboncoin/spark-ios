//
//  ButtonShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentButton

/// The configuration of the playground button.
struct ButtonShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: ButtonShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                ButtonShowcaseComponentView(model: self.model)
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
            name: "content type",
            values: ButtonShowcaseContentType.allCases,
            selectedValue: self.$model.contentType
        )

        if self.model.contentType.isTitle {
            TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        }

        if self.model.contentType.isImage {
            EnumConfigurationItemView(
                name: "icon",
                values: Iconography.allCases,
                selectedValue: self.$model.icon
            )
        }

        ToggleConfigurationItemView(name: "is a menu", isOn: self.$model.isMenu)

        OptionalEnumConfigurationItemView(
            name: "appearance",
            values: ButtonAppearance.allCases,
            selectedValue: self.$model.appearance
        )

        if self.model.appearance == nil {
            EnumConfigurationItemView(
                name: "intent",
                values: ButtonIntent.allCases,
                selectedValue: self.$model.intent
            )
            EnumConfigurationItemView(
                name: "variant",
                values: ButtonVariant.allCases,
                selectedValue: self.$model.variant
            )
        }

        EnumConfigurationItemView(
            name: "shape",
            values: ButtonShape.allCases,
            selectedValue: self.$model.shape
        )
        EnumConfigurationItemView(
            name: "size",
            values: ButtonSize.allCases,
            selectedValue: self.$model.size
        )

        if self.model.contentType == .titleAndImage {
            EnumConfigurationItemView(
                name: "alignment",
                values: ButtonAlignment.allCases,
                selectedValue: self.$model.alignment
            )
        }

        EnumConfigurationItemView(
            name: "content visibility",
            values: ButtonContentVisibility.allCases,
            selectedValue: self.$model.contentVisibility
        )
        ToggleConfigurationItemView(name: "is loading", isOn: self.$model.isLoading)
        ToggleConfigurationItemView(name: "is ∞ width", isOn: self.$model.isFullWidth)
        ToggleConfigurationItemView(name: "has feedback (device only)", isOn: self.$model.hasFeedback)
        ToggleConfigurationItemView(name: "remove styles", isOn: self.$model.removeStyles)
    }
}

#Preview {
    ButtonShowcaseConfigurationView(model: .init())
}
