//
//  SliderShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSlider

/// The configuration of the playground slider.
struct SliderShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: SliderShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                SliderShowcaseComponentView(model: self.model)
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
            values: SliderIntent.allCases,
            selectedValue: self.$model.intent
        )
        SliderConfigurationItemView(
            name: "value",
            selectedValue: self.$model.value,
            range: self.model.bounds,
            step: self.model.step,
            showValue: true
        )
        ToggleConfigurationItemView(name: "is step", isOn: self.$model.isStep)
        TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        ToggleConfigurationItemView(name: "is value label", isOn: self.$model.isValueLabel)

        if self.model.isValueLabel {
            ToggleConfigurationItemView(
                name: "is floating value label",
                isOn: self.$model.isFloatingValueLabel
            )
        }

        ToggleConfigurationItemView(name: "is range values label", isOn: self.$model.isRangeValuesLabel)
    }
}

#Preview {
    SliderShowcaseConfigurationView(model: .init())
}
