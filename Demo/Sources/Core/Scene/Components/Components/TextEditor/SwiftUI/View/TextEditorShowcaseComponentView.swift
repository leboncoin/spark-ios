//
//  TextEditorShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The Spark text editor built from a ``TextEditorShowcaseModel``.
struct TextEditorShowcaseComponentView: View {

    // MARK: - Properties

    @Bindable var model: TextEditorShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        SparkTextEditor(
            self.model.placeholder,
            text: self.$model.text
        )
        .sparkTheme(self.theme)
        .sparkTextEditorIntent(self.model.intent)
        .sparkTextEditorReadOnly(self.model.isReadOnly)
        .textEditorShowcaseAccessibility(self.model)
        .disabled(!self.model.isEnabled.value)
        .frame(height: 80)
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func textEditorShowcaseAccessibility(_ model: TextEditorShowcaseModel) -> some View {
        self.textEditorShowcaseAccessibilityLabel(model.accessibilityLabel.value)
            .textEditorShowcaseAccessibilityValue(model.accessibilityValue.value)
            .textEditorShowcaseAccessibilityHint(model.accessibilityHint.value)
    }

    @ViewBuilder
    func textEditorShowcaseAccessibilityLabel(_ value: String) -> some View {
        if value.isEmpty {
            self
        } else {
            self.sparkTextEditorAccessibilityLabel(value)
        }
    }

    @ViewBuilder
    func textEditorShowcaseAccessibilityValue(_ value: String) -> some View {
        if value.isEmpty {
            self
        } else {
            self.sparkTextEditorAccessibilityValue(value)
        }
    }

    @ViewBuilder
    func textEditorShowcaseAccessibilityHint(_ value: String) -> some View {
        if value.isEmpty {
            self
        } else {
            self.sparkTextEditorAccessibilityHint(value)
        }
    }
}
