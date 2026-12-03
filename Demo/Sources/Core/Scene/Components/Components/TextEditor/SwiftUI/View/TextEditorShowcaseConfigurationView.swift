//
//  TextEditorShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The configuration of the playground text editor.
struct TextEditorShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: TextEditorShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                TextEditorShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        TextFieldConfigurationItemView(name: "placeholder", text: self.$model.placeholder)
        EnumConfigurationItemView(
            name: "intent",
            values: TextEditorIntent.allCases,
            selectedValue: self.$model.intent
        )
        ToggleConfigurationItemView(name: "is read only", isOn: self.$model.isReadOnly)
    }
}

#Preview {
    TextEditorShowcaseConfigurationView(model: .init())
}
