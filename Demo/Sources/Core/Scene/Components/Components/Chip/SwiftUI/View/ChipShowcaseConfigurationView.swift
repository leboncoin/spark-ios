//
//  ChipShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentChip

/// The configuration of the playground chip.
struct ChipShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: ChipShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                ChipShowcaseComponentView(model: self.model)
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
            values: ChipIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "variant",
            values: ChipVariant.allCases,
            selectedValue: self.$model.variant
        )
        EnumConfigurationItemView(
            name: "alignment",
            values: ChipAlignment.allCases,
            selectedValue: self.$model.alignment
        )
        EnumConfigurationItemView(
            name: "size",
            values: ChipSize.allCases,
            selectedValue: self.$model.size
        )
        TextFieldConfigurationItemView(name: "text", text: self.$model.text)
        ToggleConfigurationItemView(name: "is custom label", isOn: self.$model.isCustomLabel)
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        ToggleConfigurationItemView(name: "is extra content", isOn: self.$model.isExtraContent)

        if self.model.isExtraContent {
            StepperConfigurationItemView(
                name: "badge value",
                value: self.$model.badgeValue,
                bounds: 1...100,
                step: 10
            )
        }

        ToggleConfigurationItemView(name: "is action", isOn: self.$model.isAction)
        ToggleConfigurationItemView(name: "is selected", isOn: self.$model.isSelected)
    }
}

#Preview {
    ChipShowcaseConfigurationView(model: .init())
}
