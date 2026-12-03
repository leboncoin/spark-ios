//
//  TextFieldShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The Spark text field built from a ``TextFieldShowcaseModel``.
struct TextFieldShowcaseComponentView: View {

    // MARK: - Properties

    let model: TextFieldShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var text: String
    @State private var value: Double = 0

    private let numberFormatter: NumberFormatter = {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        numberFormatter.generatesDecimalNumbers = true
        numberFormatter.maximumFractionDigits = 0
        numberFormatter.groupingSize = 3
        return numberFormatter
    }()

    // MARK: - Initialization

    init(model: TextFieldShowcaseModel) {
        self.model = model
        self._text = State(initialValue: model.text)
    }

    // MARK: - View

    var body: some View {
        self.textField()
            .sparkTheme(self.theme)
            .sparkTextFieldIntent(self.model.intent)
            .sparkTextFieldReadOnly(self.model.isReadOnly)
            .sparkTextFieldSecureEntry(self.model.isSecure)
            .sparkTextFieldClearMode(
                self.model.clearMode,
                customAction: self.model.contentType.isText ? nil : {
                    self.value = 0
                }
            )
            .sparkTextFieldLeftAddonConfiguration(
                hasPadding: self.model.isLeftAddonPadding,
                hasSeparator: self.model.isLeftAddonSeparator
            )
            .sparkTextFieldRightAddonConfiguration(
                hasPadding: self.model.isRightAddonPadding,
                hasSeparator: self.model.isRightAddonSeparator
            )
            .disabled(!self.model.isEnabled.value)
            .textFieldShowcaseAccessibilityLabel(self.model.accessibilityLabel.value)
            .textFieldShowcaseAccessibilityValue(self.model.accessibilityValue.value)
            .textFieldShowcaseAccessibilityHint(self.model.accessibilityHint.value)
    }

    @ViewBuilder
    private func textField() -> some View {
        let placeholder = LocalizedStringKey(self.model.placeholder)

        switch self.model.contentType {
        // Text
        case .text:
            SparkTextField(
                placeholder,
                text: self.$text,
                leftView: { self.sideView(self.model.leftViewContentType, side: .left) },
                rightView: { self.sideView(self.model.rightViewContentType, side: .right) },
                leftAddon: { self.sideView(self.model.leftAddonContentType, side: .left, isAddon: true) },
                rightAddon: { self.sideView(self.model.rightAddonContentType, side: .right, isAddon: true) }
            )

        // Number (format)
        case .number:
            SparkTextField(
                placeholder,
                value: self.$value,
                format: .number,
                leftView: { self.sideView(self.model.leftViewContentType, side: .left) },
                rightView: { self.sideView(self.model.rightViewContentType, side: .right) },
                leftAddon: { self.sideView(self.model.leftAddonContentType, side: .left, isAddon: true) },
                rightAddon: { self.sideView(self.model.rightAddonContentType, side: .right, isAddon: true) }
            )

        // Formatted number (formatter)
        case .formattedNumber:
            SparkTextField(
                placeholder,
                value: self.$value,
                formatter: self.numberFormatter,
                leftView: { self.sideView(self.model.leftViewContentType, side: .left) },
                rightView: { self.sideView(self.model.rightViewContentType, side: .right) },
                leftAddon: { self.sideView(self.model.leftAddonContentType, side: .left, isAddon: true) },
                rightAddon: { self.sideView(self.model.rightAddonContentType, side: .right, isAddon: true) }
            )

        // Currency (format)
        case .currency:
            SparkTextField(
                placeholder,
                value: self.$value,
                format: .currency(code: "EUR"),
                leftView: { self.sideView(self.model.leftViewContentType, side: .left) },
                rightView: { self.sideView(self.model.rightViewContentType, side: .right) },
                leftAddon: { self.sideView(self.model.leftAddonContentType, side: .left, isAddon: true) },
                rightAddon: { self.sideView(self.model.rightAddonContentType, side: .right, isAddon: true) }
            )
        }
    }

    // MARK: - Side View

    /// The side view (view or addon). Nothing is displayed if the content type is *none*.
    private func sideView(
        _ contentType: TextFieldSideViewContentType,
        side: TextFieldContentSide,
        isAddon: Bool = false
    ) -> TextFieldSideView {
        TextFieldSideView(
            theme: self.model.theme,
            sideViewContent: contentType,
            side: side,
            isAddon: isAddon
        )
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func textFieldShowcaseAccessibilityLabel(_ value: String) -> some View {
        if let value = value.nilIfEmpty {
            self.sparkTextFieldAccessibilityLabel(value)
        } else {
            self
        }
    }

    @ViewBuilder
    func textFieldShowcaseAccessibilityValue(_ value: String) -> some View {
        if let value = value.nilIfEmpty {
            self.sparkTextFieldAccessibilityValue(value)
        } else {
            self
        }
    }

    @ViewBuilder
    func textFieldShowcaseAccessibilityHint(_ value: String) -> some View {
        if let value = value.nilIfEmpty {
            self.sparkTextFieldAccessibilityHint(value)
        } else {
            self
        }
    }
}
