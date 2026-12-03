//
//  TextLinkShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextLink

/// The Spark text link built from a ``TextLinkShowcaseModel``.
struct TextLinkShowcaseComponentView: View {

    // MARK: - Properties

    let model: TextLinkShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.content()
            .sparkTheme(self.theme)
            .sparkTextLinkAlignment(self.model.alignment)
            .sparkTextLinkHighlightRange(self.model.highlightRange)
            .sparkTextLinkIntent(self.model.sparkIntent)
            .sparkTextLinkTypography(self.model.typography)
            .sparkTextLinkVariant(self.model.variant)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("TextLink"), showAlert: self.$isAlertPresented)
            .multilineTextAlignment(self.model.textAlignment)
            .lineLimit(self.model.numberOfLines > 0 ? self.model.numberOfLines : nil)
    }

    @ViewBuilder
    private func content() -> some View {
        if let icon = self.model.icon {
            // With image
            SparkTextLink(
                self.model.displayedText,
                image: Image(icon: icon),
                action: { self.isAlertPresented = true }
            )
        } else {
            // Without image
            SparkTextLink(
                self.model.displayedText,
                action: { self.isAlertPresented = true }
            )
        }
    }
}
