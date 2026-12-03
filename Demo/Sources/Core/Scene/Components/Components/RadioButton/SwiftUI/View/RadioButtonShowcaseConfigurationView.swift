//
//  RadioButtonShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground radio button.
struct RadioButtonShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: RadioButtonShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                RadioButtonShowcaseComponentView(model: self.model)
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
            values: RadioButtonIntent.allCases,
            selectedValue: self.$model.intent
        )
        ToggleConfigurationItemView(name: "is selected", isOn: self.$model.isSelected)
        ToggleConfigurationItemView(name: "is animated", isOn: self.$model.isAnimated)
        EnumConfigurationItemView(
            name: "content",
            values: RadioButtonShowcaseContent.allCases,
            selectedValue: self.$model.content
        )

        if self.model.content != .none {
            TextFieldConfigurationItemView(name: "text", text: self.$model.text)
        }

        if self.model.content == .custom {
            TextFieldConfigurationItemView(name: "second text", text: self.$model.secondText)
        }
    }
}

#Preview {
    RadioButtonShowcaseConfigurationView(model: .init())
}
