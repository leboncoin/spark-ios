//
//  ToggleShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground toggle.
struct ToggleShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: ToggleShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                ToggleShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        ToggleConfigurationItemView(
            name: "is on",
            isOn: self.$model.isOn
        )
        EnumConfigurationItemView(
            name: "content",
            values: ToggleShowcaseContent.allCases,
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
    ToggleShowcaseConfigurationView(model: .init())
}
