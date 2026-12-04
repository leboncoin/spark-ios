//
//  IconShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentIcon

/// The Spark icon built from an ``IconShowcaseModel``.
struct IconShowcaseComponentView: View {

    // MARK: - Properties

    let model: IconShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        // Image
        SparkIcon(Image(icon: self.model.icon))
            .sparkTheme(self.theme)
            .sparkIconIntent(self.model.sparkIntent)
            .sparkIconSize(self.model.sparkSize)
    }
}
