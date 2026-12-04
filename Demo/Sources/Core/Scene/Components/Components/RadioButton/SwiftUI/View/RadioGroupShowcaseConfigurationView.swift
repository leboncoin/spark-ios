//
//  RadioGroupShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground radio group.
struct RadioGroupShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: RadioGroupShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                RadioGroupShowcaseComponentView(model: self.model)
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
        EnumConfigurationItemView(
            name: "axis",
            values: RadioGroupAxis.allCases,
            selectedValue: self.$model.axis
        )
        ToggleConfigurationItemView(name: "is animated", isOn: self.$model.isAnimated)
        StepperConfigurationItemView(
            name: "no. of items",
            value: self.$model.numberOfItems,
            bounds: 2...4
        )
        ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)
        ToggleConfigurationItemView(name: "is long text", isOn: self.$model.isLongText)
        ToggleConfigurationItemView(name: "is last item disabled", isOn: self.$model.isLastItemDisabled)
    }
}

#Preview {
    RadioGroupShowcaseConfigurationView(model: .init())
}
