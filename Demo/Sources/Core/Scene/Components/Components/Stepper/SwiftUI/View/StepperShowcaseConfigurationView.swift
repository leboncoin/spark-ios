//
//  StepperShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentStepper

/// The configuration of the playground stepper.
struct StepperShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: StepperShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                StepperShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            },
            otherAccessibilityItemsView: {
                self.otherAccessibilityItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        OptionalEnumConfigurationItemView(
            name: "format",
            values: StepperFormat.allCases,
            selectedValue: self.$model.format
        )
        StepperConfigurationItemView(
            name: "value",
            value: self.$model.value,
            bounds: self.model.bounds,
            step: self.model.step
        )
        StepperConfigurationItemView(
            name: "step",
            value: self.$model.step,
            bounds: 1...50,
            step: 1
        )
        StepperConfigurationItemView(
            name: "lower bound",
            value: self.$model.lowerBound,
            bounds: -100...1_000,
            step: 10
        )
        StepperConfigurationItemView(
            name: "upper bound",
            value: self.$model.upperBound,
            bounds: -100...1_000,
            step: 10
        )
    }

    @ViewBuilder
    private func otherAccessibilityItemsView() -> some View {
        TextFieldConfigurationItemView(
            name: "Context",
            text: self.$model.contextAccessibilityLabel
        )
        TextFieldConfigurationItemView(
            name: "Increment",
            text: self.$model.incrementAccessibilityLabel
        )
        TextFieldConfigurationItemView(
            name: "Decrement",
            text: self.$model.decrementAccessibilityLabel
        )
    }
}

#Preview {
    StepperShowcaseConfigurationView(model: .init())
}
