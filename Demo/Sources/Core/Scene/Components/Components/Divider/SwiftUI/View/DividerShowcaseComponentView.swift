//
//  DividerShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDivider

/// The Spark divider built from a ``DividerShowcaseModel``.
struct DividerShowcaseComponentView: View {

    // MARK: - Properties

    let model: DividerShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.divider()
            .sparkTheme(self.theme)
            .sparkDividerIntent(self.model.intent)
            .sparkDividerAxis(self.model.axis)
            .sparkDividerAlignment(self.model.alignment)
            .frame(minHeight: self.model.axis.height)
    }

    @ViewBuilder
    private func divider() -> some View {
        switch (self.model.text.isEmpty, self.model.isCustomContent) {
        // Without text
        case (true, _):
            SparkDivider()

        // With text
        case (false, false):
            SparkDivider(self.model.text)

        // With custom content
        case (false, true):
            SparkDivider {
                Text(self.model.text + " ") +
                Text(self.model.secondText)
                    .foregroundColor(.blue)
                    .italic()
            }
        }
    }
}
