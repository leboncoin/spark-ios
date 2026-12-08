//
//  ProgressBarIndeterminateShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The Spark indeterminate progress bar built from a ``ProgressBarIndeterminateShowcaseModel``.
struct ProgressBarIndeterminateShowcaseComponentView: View {

    // MARK: - Properties

    let model: ProgressBarIndeterminateShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        SparkProgressBarIndeterminate(isAnimated: self.model.isAnimated)
            .sparkTheme(self.theme)
            .sparkProgressBarIntent(self.model.intent)
            .sparkProgressBarShape(self.model.shape)
            .frame(maxWidth: 200)
    }
}
