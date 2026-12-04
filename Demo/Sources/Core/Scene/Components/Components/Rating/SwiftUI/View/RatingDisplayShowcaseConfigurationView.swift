//
//  RatingDisplayShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The configuration of the playground rating display.
struct RatingDisplayShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: RatingDisplayShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                RatingDisplayShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        StepperConfigurationItemView(
            name: "value",
            value: self.$model.value,
            bounds: 0...5,
            step: 0.25
        )
        EnumConfigurationItemView(
            name: "stars",
            values: RatingDisplayStars.allCases,
            selectedValue: self.$model.stars
        )
        EnumConfigurationItemView(
            name: "size",
            values: RatingDisplaySize.allCases,
            selectedValue: self.$model.size
        )
        TextFieldConfigurationItemView(name: "value text", text: self.$model.valueText)

        if !self.model.valueText.isEmpty {
            TextFieldConfigurationItemView(name: "count text", text: self.$model.countText)
            TextFieldConfigurationItemView(name: "additional text", text: self.$model.additionalText)
            ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)
        }
    }
}

#Preview {
    RatingDisplayShowcaseConfigurationView(model: .init())
}
