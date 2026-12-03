//
//  SegmentedControlShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedControl

/// The configuration of the playground segmented control.
struct SegmentedControlShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: SegmentedControlShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                SegmentedControlShowcaseComponentView(model: self.model)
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
            name: "content type",
            values: SegmentedControlContentType.multipleCases,
            selectedValue: self.$model.contentType
        )
        StepperConfigurationItemView(
            name: "no. of items",
            value: self.$model.numberOfItems,
            bounds: 2...8
        )

        if self.model.contentType.isText {
            TextFieldConfigurationItemView(name: "text", text: self.$model.text)
        }

        if self.model.contentType.isIcon {
            EnumConfigurationItemView(
                name: "icon",
                values: Iconography.allCases,
                selectedValue: self.$model.icon
            )
        }

        StepperConfigurationItemView(
            name: "row length",
            value: self.$model.rowLength,
            bounds: 0...8
        )
        ToggleConfigurationItemView(name: "is item disabled", isOn: self.$model.isItemDisabled)
    }
}

#Preview {
    SegmentedControlShowcaseConfigurationView(model: .init())
}
