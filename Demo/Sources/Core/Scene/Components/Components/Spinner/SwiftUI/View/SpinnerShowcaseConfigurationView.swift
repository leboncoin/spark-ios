//
//  SpinnerShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSpinner

/// The configuration of the playground spinner.
struct SpinnerShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: SpinnerShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                SpinnerShowcaseComponentView(model: self.model)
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
            values: SpinnerDemoIntent.allCases,
            selectedValue: self.$model.intent
        )

        if self.model.intent == .custom {
            ColorTokensConfigurationItemView(
                selectedValue: self.$model.intentCustomColorToken
            )
        }

        EnumConfigurationItemView(
            name: "size",
            values: SpinnerSize.allCases,
            selectedValue: self.$model.size
        )
    }
}

#Preview {
    SpinnerShowcaseConfigurationView(model: .init())
}
