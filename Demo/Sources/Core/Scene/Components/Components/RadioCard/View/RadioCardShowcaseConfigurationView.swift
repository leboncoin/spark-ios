//
//  RadioCardShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground radio card group.
struct RadioCardShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: RadioCardShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                RadioCardShowcaseComponentView(model: self.model)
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
            name: "orientation",
            values: SelectionCardOrientation.allCases,
            selectedValue: self.$model.orientation
        )
        ToggleConfigurationItemView(name: "is radio button hidden", isOn: self.$model.isRadioButtonHidden)
        StepperConfigurationItemView(
            name: "no. of cards",
            value: self.$model.numberOfCards,
            bounds: 2...4
        )
        ToggleConfigurationItemView(name: "is slot", isOn: self.$model.isSlot)
        ToggleConfigurationItemView(name: "is description", isOn: self.$model.isDescription)
        ToggleConfigurationItemView(name: "is addon", isOn: self.$model.isAddon)
        ToggleConfigurationItemView(name: "is last card disabled", isOn: self.$model.isLastCardDisabled)
    }
}

#Preview {
    RadioCardShowcaseConfigurationView(model: .init())
}
