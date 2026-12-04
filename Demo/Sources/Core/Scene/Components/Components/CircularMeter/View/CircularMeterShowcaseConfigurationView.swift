//
//  CircularMeterShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCircularMeter

/// The configuration of the playground circular meter.
struct CircularMeterShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: CircularMeterShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                CircularMeterShowcaseComponentView(model: self.model)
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
            values: CircularMeterIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "size",
            values: CircularMeterSize.allCases,
            selectedValue: self.$model.size
        )
        SliderConfigurationItemView(
            name: "value",
            selectedValue: self.$model.value,
            range: 0.0...1.0,
            step: 0.01
        )
        EnumConfigurationItemView(
            name: "display type",
            values: CircularMeterDisplayType.allCases,
            selectedValue: self.$model.displayType
        )

        if self.model.displayType == .text {
            TextFieldConfigurationItemView(name: "value text", text: self.$model.valueText)
        }

        if self.model.displayType == .icon {
            EnumConfigurationItemView(
                name: "icon",
                values: Iconography.allCases,
                selectedValue: self.$model.icon
            )
        }

        if self.model.displayType.isContent {
            TextFieldConfigurationItemView(name: "content text", text: self.$model.contentText)
            ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)
        }
    }
}

#Preview {
    CircularMeterShowcaseConfigurationView(model: .init())
}
