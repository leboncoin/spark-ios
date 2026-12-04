//
//  SnackbarConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct SnackbarConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = SnackbarConfiguration
    typealias ComponentUIView = UIButton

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
            mainItemsView: { self.itemsView() }
        )
    }

    @ViewBuilder
    private func itemsView() -> some View {
        EnumConfigurationItemView(
            name: "direction",
            values: SnackbarDirection.allCases,
            selectedValue: self.configuration.direction
        )

        EnumConfigurationItemView(
            name: "intent",
            values: SnackbarIntent.allCases,
            selectedValue: self.configuration.intent
        )

        EnumConfigurationItemView(
            name: "alignment",
            values: SnackbarAlignment.allCases,
            selectedValue: self.configuration.alignment
        )

        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.configuration.icon
        )

        TextFieldConfigurationItemView(
            name: "title",
            text: self.configuration.title
        )

        ToggleConfigurationItemView(
            name: "is attributed title",
            isOn: self.configuration.uiKitIsAttributedTitle
        )

        TextFieldConfigurationItemView(
            name: "message",
            text: self.configuration.message
        )

        ToggleConfigurationItemView(
            name: "is attributed message",
            isOn: self.configuration.uiKitIsAttributedMessage
        )

        ToggleConfigurationItemView(
            name: "has button",
            isOn: self.configuration.hasButton
        )

        if self.configuration.wrappedValue.hasButton {
            TextFieldConfigurationItemView(
                name: "button",
                text: self.configuration.buttonTitle
            )
        }

        OptionalEnumConfigurationItemView(
            name: "auto dismiss delay",
            values: SnackbarAutoDismissDelay.allCases,
            selectedValue: self.configuration.autoDismissDelay
        )

        ToggleConfigurationItemView(
            name: "is animated",
            isOn: self.configuration.uiKitIsAnimated
        )
    }
}
#endif
