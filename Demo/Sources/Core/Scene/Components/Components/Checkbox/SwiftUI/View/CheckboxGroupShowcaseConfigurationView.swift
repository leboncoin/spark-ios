//
//  CheckboxGroupShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The configuration of the playground checkbox group.
struct CheckboxGroupShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: CheckboxGroupShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                CheckboxGroupShowcaseComponentView(model: self.model)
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
            name: "axis",
            values: CheckboxGroupAxis.allCases,
            selectedValue: self.$model.axis
        )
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
    CheckboxGroupShowcaseConfigurationView(model: .init())
}
