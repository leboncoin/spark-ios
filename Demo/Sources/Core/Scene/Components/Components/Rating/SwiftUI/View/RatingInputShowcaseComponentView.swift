//
//  RatingInputShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The Spark rating input built from a ``RatingInputShowcaseModel``.
struct RatingInputShowcaseComponentView: View {

    // MARK: - Properties

    @Bindable var model: RatingInputShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        SparkRatingInput(value: self.$model.value)
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }
}
