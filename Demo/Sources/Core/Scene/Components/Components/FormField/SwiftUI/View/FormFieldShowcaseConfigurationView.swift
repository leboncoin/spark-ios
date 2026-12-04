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
            },
            otherAccessibilityItemsView: {
                self.otherAccessibilityItemsView()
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
            name: "feedback state",
            values: FormFieldFeedbackState.allCases,
            selectedValue: self.$model.feedbackState
        )
        TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        ToggleConfigurationItemView(name: "is required", isOn: self.$model.isRequired)
        TextFieldConfigurationItemView(name: "helper", text: self.$model.helper)
        OptionalEnumConfigurationItemView(
            name: "helper icon",
            values: Iconography.allCases,
            selectedValue: self.$model.helperIcon
        )
        OptionalEnumConfigurationItemView(
            name: "clear button icon",
            values: Iconography.allCases,
            selectedValue: self.$model.clearButtonIcon
        )

        if self.model.clearButtonIcon != nil {
            TextFieldConfigurationItemView(
                name: "clear button title",
                text: self.$model.clearButtonTitle
            )
        }

        if self.model.componentType.isSecondaryHelper {
            ToggleConfigurationItemView(name: "is counter", isOn: self.$model.isCounter)
        }
    }

    @ViewBuilder
    private func otherAccessibilityItemsView() -> some View {
        TextFieldConfigurationItemView(
            name: "title accessibility label",
            text: self.$model.titleAccessibilityLabel,
            orientation: .vertical
        )
        TextFieldConfigurationItemView(
            name: "clear button accessibility label",
            text: self.$model.clearButtonAccessibilityLabel,
            orientation: .vertical
        )
        TextFieldConfigurationItemView(
            name: "helper accessibility label",
            text: self.$model.helperAccessibilityLabel,
            orientation: .vertical
        )
        TextFieldConfigurationItemView(
            name: "secondary helper accessibility label",
            text: self.$model.secondaryHelperAccessibilityLabel,
            orientation: .vertical
        )
        TextFieldConfigurationItemView(
            name: "secondary helper accessibility value",
            text: self.$model.secondaryHelperAccessibilityValue,
            orientation: .vertical
        )
    }
}

#Preview {
    FormFieldShowcaseConfigurationView(model: .init())
}
