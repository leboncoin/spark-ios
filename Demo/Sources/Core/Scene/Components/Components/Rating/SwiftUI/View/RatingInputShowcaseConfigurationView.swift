//
//  RatingInputShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The configuration of the playground rating input.
struct RatingInputShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: RatingInputShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                RatingInputShowcaseComponentView(model: self.model)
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
            step: 1
        )
    }
}

#Preview {
    RatingInputShowcaseConfigurationView(model: .init())
}
