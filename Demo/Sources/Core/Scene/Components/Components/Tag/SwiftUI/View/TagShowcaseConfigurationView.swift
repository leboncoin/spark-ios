//
//  TagShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTag

/// The configuration of the playground tag.
struct TagShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: TagShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                TagShowcaseComponentView(model: self.model)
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
            values: TagIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "variant",
            values: TagVariant.allCases,
            selectedValue: self.$model.variant
        )
        EnumConfigurationItemView(
            name: "size",
            values: TagSize.allCases,
            selectedValue: self.$model.size
        )
        ToggleConfigurationItemView(name: "is highlighted", isOn: self.$model.isHighlighted)
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        TextFieldConfigurationItemView(name: "text", text: self.$model.text)
        ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)

        if self.model.isCustomContent {
            TextFieldConfigurationItemView(name: "second text", text: self.$model.secondText)
        }
    }
}

#Preview {
    TagShowcaseConfigurationView(model: .init())
}
