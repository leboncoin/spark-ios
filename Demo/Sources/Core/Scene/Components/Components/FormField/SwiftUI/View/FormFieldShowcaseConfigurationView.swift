//
//  FormFieldShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFormField

/// The configuration of the playground form field.
struct FormFieldShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: FormFieldShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                FormFieldShowcaseComponentView(model: self.model)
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
            name: "component type",
            values: FormFieldComponentType.allCases,
            selectedValue: self.$model.componentType
        )
        EnumConfigurationItemView(
            name: "state",
            values: FormFieldState.allCases,
            selectedValue: self.$model.state
        )
        TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        ToggleConfigurationItemView(name: "is required", isOn: self.$model.isRequired)

        if self.model.isRequired {
            EnumConfigurationItemView(
                name: "required style",
                values: FormFieldRequiredStyle.allCases,
                selectedValue: self.$model.requiredStyle
            )
        }

        TextFieldConfigurationItemView(name: "description", text: self.$model.descriptionText)
        TextFieldConfigurationItemView(name: "helper", text: self.$model.helper)
        ToggleConfigurationItemView(name: "is clear button", isOn: self.$model.isClearButton)

        if self.model.componentType.isSecondaryHelper {
            ToggleConfigurationItemView(name: "is counter", isOn: self.$model.isCounter)
        }
    }
}

#Preview {
    FormFieldShowcaseConfigurationView(model: .init())
}
