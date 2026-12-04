//
//  ButtonShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentButton

/// The Spark button (with title and/or image) built from a ``ButtonShowcaseModel``.
struct ButtonShowcaseComponentView: View {

    // MARK: - Properties

    let model: ButtonShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.button()
            .sparkTheme(self.theme)
            .styled(model: self.model)
            .sparkButtonShape(self.model.shape)
            .sparkButtonSize(self.model.size)
            .sparkButtonAlignment(self.model.alignment)
            .sparkButtonContentVisibility(self.model.contentVisibility)
            .sparkButtonIsLoading(self.model.isLoading)
            .sparkButtonMaxWidth(self.model.isFullWidth ? .infinity : nil)
            .sparkButtonHasFeedback(self.model.hasFeedback)
            .sparkButtonRemoveStyles(self.model.removeStyles)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("Button"), showAlert: self.$isAlertPresented)
            .accessibilityLabel(self.model.accessibilityLabel.value)
    }

    // MARK: - Button

    @ViewBuilder
    private func button() -> some View {
        let image = Image(icon: self.model.icon)

        switch (self.model.contentType, self.model.isMenu) {
        // Title, with action
        case (.title, false):
            SparkButton(self.model.title, action: { self.isAlertPresented = true })

        // Title, with menu
        case (.title, true):
            SparkButton(self.model.title) {
                self.menu()
            }

        // Title and image, with action
        case (.titleAndImage, false):
            SparkButton(
                self.model.title,
                image: image,
                action: { self.isAlertPresented = true }
            )

        // Title and image, with menu
        case (.titleAndImage, true):
            SparkButton(self.model.title, image: image) {
                self.menu()
            }

        // Image only (icon button), with action
        case (.image, false):
            SparkButton(image, action: { self.isAlertPresented = true })

        // Image only (icon button), with menu
        case (.image, true):
            SparkButton(image) {
                self.menu()
            }
        }
    }

    @ViewBuilder
    private func menu() -> some View {
        Button("Edit") { self.isAlertPresented = true }
        Button("Delete") { self.isAlertPresented = true }
        Button("Share") { self.isAlertPresented = true }
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func styled(model: ButtonShowcaseModel) -> some View {
        if let appearance = model.appearance {
            self.sparkButtonAppearance(appearance)
        } else {
            self.sparkButtonIntent(model.intent)
                .sparkButtonVariant(model.variant)
        }
    }
}
