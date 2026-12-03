//
//  ProgressBarIndeterminateShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The configuration of the playground indeterminate progress bar.
struct ProgressBarIndeterminateShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: ProgressBarIndeterminateShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                ProgressBarIndeterminateShowcaseComponentView(model: self.model)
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
            values: ProgressBarIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "shape",
            values: ProgressBarShape.allCases,
            selectedValue: self.$model.shape
        )
        ToggleConfigurationItemView(name: "is animated", isOn: self.$model.isAnimated)
    }
}

#Preview {
    ProgressBarIndeterminateShowcaseConfigurationView(model: .init())
}
