//
//  CardShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The Spark card built from a ``CardShowcaseModel``.
struct CardShowcaseComponentView: View {

    // MARK: - Properties

    let model: CardShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.card()
            .sparkTheme(self.theme)
            .sparkCardIntent(self.model.intent)
            .sparkCardVariant(self.model.variant)
            .sparkCardIsHighlighted(self.model.isHighlighted)
            .sparkCardPadding(self.model.padding)
            .sparkCardHeaderPosition(self.model.headerPosition)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("Card"), showAlert: self.$isAlertPresented)
            .padding(.top, self.model.headerType != nil && self.model.headerPosition == .border ? 20 : 0)
    }

    // MARK: - Card

    @ViewBuilder
    private func card() -> some View {
        switch (self.model.headerType, self.model.isAction) {
        // No header, no action
        case (nil, false):
            SparkCard(content: self.content)

        // No header, with action
        case (nil, true):
            SparkCard(
                content: self.content,
                action: { self.isAlertPresented = true }
            )

        // Text header, no action
        case (.text, false):
            SparkCard(
                header: self.model.header,
                content: self.content
            )

        // Text header, with action
        case (.text, true):
            SparkCard(
                header: self.model.header,
                content: self.content,
                action: { self.isAlertPresented = true }
            )

        // Custom header, no action
        case (.custom, false):
            SparkCard(
                header: self.customHeader,
                content: self.content
            )

        // Custom header, with action
        case (.custom, true):
            SparkCard(
                header: self.customHeader,
                content: self.content,
                action: { self.isAlertPresented = true }
            )
        }
    }

    // MARK: - Subviews

    @ViewBuilder
    private func customHeader() -> some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
            Text(self.model.header)
                .bold()
        }
    }

    @ViewBuilder
    private func content() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome on Card")
                .bold()

            Text("Nam eu sapien finibus, auctor purusan varius, sagittis turpis.")
                .multilineTextAlignment(.leading)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
