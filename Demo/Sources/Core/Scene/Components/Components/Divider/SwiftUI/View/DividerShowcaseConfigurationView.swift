//
//  DividerShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDivider

/// The configuration of the playground divider.
struct DividerShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: DividerShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                DividerShowcaseComponentView(model: self.model)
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
            name: "intent",
            values: DividerIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "axis",
            values: DividerAxis.allCases,
            selectedValue: self.$model.axis
        )
        TextFieldConfigurationItemView(name: "text", text: self.$model.text)

        if !self.model.text.isEmpty {
            EnumConfigurationItemView(
                name: "alignment",
                values: DividerAlignment.allCases,
                selectedValue: self.$model.alignment
            )
            ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)

            if self.model.isCustomContent {
                TextFieldConfigurationItemView(name: "second text", text: self.$model.secondText)
            }
        }
    }
}

#Preview {
    DividerShowcaseConfigurationView(model: .init())
}
