//
//  BadgeShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 26/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentBadge

/// The configuration of the playground badge.
struct BadgeShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: BadgeShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                BadgeShowcaseComponentView(model: self.model)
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
            values: BadgeIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "size",
            values: BadgeSize.allCases,
            selectedValue: self.$model.size
        )
        ToggleConfigurationItemView(name: "is value", isOn: self.$model.isValue)

        if self.model.isValue {
            StepperConfigurationItemView(
                name: "value",
                value: self.$model.value,
                bounds: 0...110,
                step: 5
            )
            TextFieldConfigurationItemView(name: "unit", text: self.$model.unit)
        }

        ToggleConfigurationItemView(name: "is border", isOn: self.$model.isBorder)
        ToggleConfigurationItemView(name: "is attached", isOn: self.$model.isAttached)

        if self.model.isAttached {
            EnumConfigurationItemView(
                name: "position",
                values: BadgePosition.allCases,
                selectedValue: self.$model.position
            )
        }
    }
}

#Preview {
    BadgeShowcaseConfigurationView(model: .init())
}
