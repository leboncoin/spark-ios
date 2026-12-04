//
//  DotsIndicatorShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// The configuration of the playground dots indicator.
struct DotsIndicatorShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: DotsIndicatorShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                DotsIndicatorShowcaseComponentView(model: self.model)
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
            name: "size",
            values: DotsIndicatorSize.allCases,
            selectedValue: self.$model.size
        )
        EnumConfigurationItemView(
            name: "intent",
            values: DotsIndicatorIntent.allCases,
            selectedValue: self.$model.intent
        )
        StepperConfigurationItemView(
            name: "number of pages",
            value: self.$model.numberOfPages,
            bounds: 1...10,
            step: 1
        )
        StepperConfigurationItemView(
            name: "current page",
            value: self.$model.currentPage,
            bounds: 0...max(self.model.numberOfPages - 1, 0),
            step: 1
        )
        ToggleConfigurationItemView(
            name: "is interactive",
            isOn: self.$model.isInteractive
        )
    }
}

#Preview {
    DotsIndicatorShowcaseConfigurationView(model: .init())
}
