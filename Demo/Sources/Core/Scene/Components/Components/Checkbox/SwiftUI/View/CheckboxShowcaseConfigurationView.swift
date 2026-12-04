//
//  CheckboxShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground checkbox.
struct CheckboxShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: CheckboxShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                CheckboxShowcaseComponentView(model: self.model)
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
            values: CheckboxIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "selection state",
            values: CheckboxSelectionState.allCases,
            selectedValue: self.$model.selectionState
        )
        EnumConfigurationItemView(
            name: "content",
            values: CheckboxShowcaseContent.allCases,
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
    CheckboxShowcaseConfigurationView(model: .init())
}
