//
//  TabShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTab

/// The configuration of the playground tab.
struct TabShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: TabShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                TabShowcaseComponentView(model: self.model)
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
            values: TabIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "size",
            values: TabSize.allCases,
            selectedValue: self.$model.size
        )
        ToggleConfigurationItemView(
            name: "apportions segment widths by content",
            isOn: self.$model.apportionsSegmentWidthsByContent
        )
        EnumConfigurationItemView(
            name: "content",
            values: TabShowcaseContentType.allCases,
            selectedValue: self.$model.contentType
        )
        ToggleConfigurationItemView(name: "is extra label", isOn: self.$model.isExtraLabel)
        StepperConfigurationItemView(
            name: "number of items",
            value: self.$model.numberOfItems,
            bounds: 2...6,
            step: 1
        )
    }
}

#Preview {
    TabShowcaseConfigurationView(model: .init())
}
