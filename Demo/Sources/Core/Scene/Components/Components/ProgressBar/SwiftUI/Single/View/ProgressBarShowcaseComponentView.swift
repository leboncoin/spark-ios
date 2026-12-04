//
//  ProgressBarShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The Spark progress bar built from a ``ProgressBarShowcaseModel``.
struct ProgressBarShowcaseComponentView: View {

    // MARK: - Properties

    let model: ProgressBarShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        SparkProgressBar(value: self.model.cgFloatValue())
            .sparkTheme(self.theme)
            .sparkProgressBarIntent(self.model.intent)
            .sparkProgressBarShape(self.model.shape)
    }
}
