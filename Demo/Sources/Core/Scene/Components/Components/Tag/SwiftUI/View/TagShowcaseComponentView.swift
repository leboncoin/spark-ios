//
//  TagShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTag

/// The Spark tag built from a ``TagShowcaseModel``.
struct TagShowcaseComponentView: View {

    // MARK: - Properties

    let model: TagShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.content()
            .sparkTheme(self.theme)
            .sparkTagIntent(self.model.intent)
            .sparkTagVariant(self.model.variant)
            .sparkTagSize(self.model.size)
            .sparkTagIsHighlighted(self.model.isHighlighted)
    }

    @ViewBuilder
    private func content() -> some View {
        switch (self.model.icon, self.model.isCustomContent, self.model.text.isEmpty) {
        // Icon, custom label
        case (.some(let icon), true, _):
            SparkTag(
                icon: Image(icon: icon),
                label: { self.customLabel() }
            )

        // No icon, custom label
        case (nil, true, _):
            SparkTag(label: { self.customLabel() })

        // Icon, text
        case (.some(let icon), false, false):
            SparkTag(
                self.model.text,
                icon: Image(icon: icon)
            )

        // Icon only
        case (.some(let icon), false, true):
            SparkTag(icon: Image(icon: icon))

        // Text only
        case (nil, false, _):
            SparkTag(self.model.text)
        }
    }

    // MARK: - Label

    private func customLabel() -> some View {
        Text(self.model.text + " ") +
        Text(self.model.secondText)
            .foregroundColor(.blue)
            .italic()
    }
}
