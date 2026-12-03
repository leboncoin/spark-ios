//
//  IconShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentIcon

/// The configuration of the playground icon.
struct IconShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: IconShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                IconShowcaseComponentView(model: self.model)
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
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        EnumConfigurationItemView(
            name: "intent",
            values: IconDemoIntent.allCases,
            selectedValue: self.$model.intent
        )

        if self.model.intent == .custom {
            ColorTokensConfigurationItemView(
                selectedValue: self.$model.intentCustomColorToken
            )
        }

        EnumConfigurationItemView(
            name: "size",
            values: IconDemoSize.allCases,
            selectedValue: self.$model.size
        )

        if self.model.size == .custom {
            StepperConfigurationItemView(
                name: "custom size",
                value: self.$model.sizeCustomValue,
                bounds: 0...100,
                step: 10
            )
        }
    }
}

#Preview {
    IconShowcaseConfigurationView(model: .init())
}
