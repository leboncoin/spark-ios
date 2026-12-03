//
//  ToggleConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct ToggleConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = ToggleConfiguration
    typealias ComponentUIView = SparkUISwitch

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
        TextFieldConfigurationItemView(
            name: "text",
            text: self.configuration.text
        )

        ToggleConfigurationItemView(
            name: "is attributed text",
            isOn: self.configuration.uiKitIsAttributedText
        )

        ToggleConfigurationItemView(
            name: "is on",
            isOn: self.configuration.uiKitIsOn
        )

        ToggleConfigurationItemView(
            name: "is animated",
            isOn: self.configuration.uiKitIsAnimated
        )
    }
}
#endif
