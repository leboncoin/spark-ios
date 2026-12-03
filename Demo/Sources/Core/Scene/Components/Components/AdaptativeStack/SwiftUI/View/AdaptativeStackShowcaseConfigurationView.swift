//
//  AdaptativeStackShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The configuration of the playground adaptative stack.
struct AdaptativeStackShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: AdaptativeStackShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                AdaptativeStackShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        TextFieldConfigurationItemView(
            name: "text 1",
            text: self.$model.text1
        )
        TextFieldConfigurationItemView(
            name: "text 2",
            text: self.$model.text2
        )
        TextFieldConfigurationItemView(
            name: "text 3",
            text: self.$model.text3
        )
        EnumConfigurationItemView(
            name: "axis",
            values: AdaptiveStackAxis.allCases,
            selectedValue: self.$model.axis
        )
        EnumConfigurationItemView(
            name: "alignment",
            values: AdaptiveStackAlignment.allCases,
            selectedValue: self.$model.alignment
        )
        StepperConfigurationItemView(
            name: "spacing",
            value: self.$model.spacing,
            bounds: 0...32,
            step: 4
        )
        EnumConfigurationItemView(
            name: "accessibility alignment",
            values: AdaptiveStackAlignment.allCases,
            selectedValue: self.$model.accessibilityAlignment
        )
        StepperConfigurationItemView(
            name: "accessibility spacing",
            value: self.$model.accessibilitySpacing,
            bounds: 0...32,
            step: 4
        )
        OptionalPickerConfigurationItemView(
            name: "show accessibility stack",
            values: [false, true],
            selectedValue: self.$model.showAccessibilityStack
        )
    }
}

#Preview {
    AdaptativeStackShowcaseConfigurationView(model: .init())
}
