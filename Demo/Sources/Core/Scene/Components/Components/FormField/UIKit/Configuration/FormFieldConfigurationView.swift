//
//  FormFieldConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct FormFieldConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = FormFieldConfiguration
    typealias ComponentUIView = FormFieldDynamicUIView

    // MARK: - Properties

    var configuration: Binding<Configuration>
    let componentImplementationViewRepresentable: ComponentImplementationRepresentable

    // MARK: - Initialization

    init(
        configuration: Binding<Configuration>,
        componentImplementationViewRepresentable: ComponentImplementationRepresentable
    ) {
        self.configuration = configuration
        self.componentImplementationViewRepresentable = componentImplementationViewRepresentable
    }

    // MARK: - View

    var body: some View {
        ComponentConfigurationView(
            configuration: self.configuration,
            componentView: { self.componentImplementationViewRepresentable },
            mainItemsView: {
                self.itemsView()
            },
            otherAccessibilityItemsView: {
                self.otherAccessibilityItemsView()
            }
        )
    }

    @ViewBuilder
    private func itemsView() -> some View {
        EnumConfigurationItemView(
            name: "feedback state",
            values: FormFieldFeedbackState.allCases,
            selectedValue: self.configuration.feedbackState
        )

        TextFieldConfigurationItemView(
            name: "title",
            text: self.configuration.title
        )

        ToggleConfigurationItemView(
            name: "is required",
            isOn: self.configuration.isRequired
        )

        OptionalEnumConfigurationItemView(
            name: "clear button icon",
            values: Iconography.allCases,
            selectedValue: self.configuration.clearButtonIcon
        )

        TextFieldConfigurationItemView(
            name: "helper",
            text: self.configuration.helper
        )

        OptionalEnumConfigurationItemView(
            name: "helper icon",
            values: Iconography.allCases,
            selectedValue: self.configuration.helperIcon
        )
    }

    @ViewBuilder
    private func otherAccessibilityItemsView() -> some View {
        TextFieldConfigurationItemView(
            name: "title accessibility label",
            text: self.configuration.titleAccessibilityLabel,
            orientation: .vertical
        )

        TextFieldConfigurationItemView(
            name: "clear button accessibility label",
            text: self.configuration.clearButtonAccessibilityLabel,
            orientation: .vertical
        )

        TextFieldConfigurationItemView(
            name: "helper accessibility label",
            text: self.configuration.helperAccessibilityLabel,
            orientation: .vertical
        )

        TextFieldConfigurationItemView(
            name: "secondary helper accessibility label",
            text: self.configuration.secondaryHelperAccessibilityLabel,
            orientation: .vertical
        )

        TextFieldConfigurationItemView(
            name: "secondary helper accessibility value",
            text: self.configuration.secondaryHelperAccessibilityValue,
            orientation: .vertical
        )
    }
}
#endif
