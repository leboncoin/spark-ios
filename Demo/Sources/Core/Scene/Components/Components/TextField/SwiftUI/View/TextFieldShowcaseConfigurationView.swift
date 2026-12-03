//
//  TextFieldShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The configuration of the playground text field.
struct TextFieldShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: TextFieldShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                TextFieldShowcaseComponentView(model: self.model)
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
            values: TextFieldContentType.allCases,
            selectedValue: self.$model.contentType
        )
        TextFieldConfigurationItemView(name: "placeholder", text: self.$model.placeholder)
        EnumConfigurationItemView(
            name: "intent",
            values: TextFieldIntent.allCases,
            selectedValue: self.$model.intent
        )
        ToggleConfigurationItemView(name: "is read only", isOn: self.$model.isReadOnly)
        ToggleConfigurationItemView(name: "is secure", isOn: self.$model.isSecure)
        EnumConfigurationItemView(
            name: "clear mode",
            values: TextFieldClearMode.allCases,
            selectedValue: self.$model.clearMode
        )
        EnumConfigurationItemView(
            name: "left view",
            values: TextFieldSideViewContentType.allCases,
            selectedValue: self.$model.leftViewContentType
        )
        EnumConfigurationItemView(
            name: "right view",
            values: TextFieldSideViewContentType.allCases,
            selectedValue: self.$model.rightViewContentType
        )
        EnumConfigurationItemView(
            name: "left addon",
            values: TextFieldSideViewContentType.allCases,
            selectedValue: self.$model.leftAddonContentType
        )

        if !self.model.leftAddonContentType.isEmptyView {
            ToggleConfigurationItemView(name: "is left addon padding", isOn: self.$model.isLeftAddonPadding)
            ToggleConfigurationItemView(name: "is left addon separator", isOn: self.$model.isLeftAddonSeparator)
        }

        EnumConfigurationItemView(
            name: "right addon",
            values: TextFieldSideViewContentType.allCases,
            selectedValue: self.$model.rightAddonContentType
        )

        if !self.model.rightAddonContentType.isEmptyView {
            ToggleConfigurationItemView(name: "is right addon padding", isOn: self.$model.isRightAddonPadding)
            ToggleConfigurationItemView(name: "is right addon separator", isOn: self.$model.isRightAddonSeparator)
        }
    }
}

#Preview {
    TextFieldShowcaseConfigurationView(model: .init())
}
