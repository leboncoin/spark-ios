//
//  TextFieldShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The documentation page of the text field, with one section for each property.
/// The Spark text field is implemented directly by ``TextFieldShowcaseComponentView``.
struct TextFieldShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = TextFieldShowcaseModel
    typealias Code = TextFieldShowcaseCode

    // MARK: - Properties

    /// The model of the playground text field, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .textFieldTitle,
            documentationLinks: TextFieldDocumentationLinks(),
            componentView: {
                TextFieldShowcaseComponentView(model: self.model)
            },
            configurationView: {
                TextFieldShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension TextFieldShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.addonPropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content type
        self.property(
            title: .textFieldContentTypeTitle,
            description: .textFieldContentTypeDescription,
            keyPath: \.contentType,
            values: TextFieldContentType.allCases
        )

        // Placeholder
        self.property(
            title: .textFieldPlaceholderTitle,
            description: .textFieldPlaceholderDescription,
            keyPath: \.placeholder,
            values: nil,
            valueName: { $0 }
        )

        // Left view
        self.property(
            title: .textFieldLeftViewTitle,
            description: .textFieldLeftViewDescription,
            keyPath: \.leftViewContentType,
            values: TextFieldSideViewContentType.allCases
        )

        // Right view
        self.property(
            title: .textFieldRightViewTitle,
            description: .textFieldRightViewDescription,
            keyPath: \.rightViewContentType,
            values: TextFieldSideViewContentType.allCases
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .textFieldIntentTitle,
            description: .textFieldIntentDescription,
            keyPath: \.intent,
            values: TextFieldIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Read only
        self.property(
            title: .textFieldReadOnlyTitle,
            description: .textFieldReadOnlyDescription,
            model: Model(text: "Spark"),
            keyPath: \.isReadOnly,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isReadOnly] }
        )

        // Secure entry
        self.property(
            title: .textFieldSecureTitle,
            description: .textFieldSecureDescription,
            model: Model(text: "Password"),
            keyPath: \.isSecure,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isSecure] }
        )

        // Clear mode
        self.property(
            title: .textFieldClearModeTitle,
            description: .textFieldClearModeDescription,
            model: Model(text: "Spark"),
            keyPath: \.clearMode,
            values: TextFieldClearMode.allCases,
            modifiers: { _ in [.clearMode] }
        )

        // Enabled
        self.property(
            title: .textFieldEnabledTitle,
            description: .textFieldEnabledDescription,
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
        )
    }

    @ViewBuilder
    func addonPropertiesView() -> some View {
        // Left addon
        self.property(
            title: .textFieldLeftAddonTitle,
            description: .textFieldLeftAddonDescription,
            keyPath: \.leftAddonContentType,
            values: TextFieldSideViewContentType.allCases
        )

        // Right addon
        self.property(
            title: .textFieldRightAddonTitle,
            description: .textFieldRightAddonDescription,
            keyPath: \.rightAddonContentType,
            values: TextFieldSideViewContentType.allCases
        )

        // Addon padding
        self.property(
            title: .textFieldAddonPaddingTitle,
            description: .textFieldAddonPaddingDescription,
            model: Model(leftAddonContentType: .text),
            keyPath: \.isLeftAddonPadding,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.leftAddonConfiguration] }
        )

        // Addon separator
        self.property(
            title: .textFieldAddonSeparatorTitle,
            description: .textFieldAddonSeparatorDescription,
            model: Model(leftAddonContentType: .text),
            keyPath: \.isLeftAddonSeparator,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.leftAddonConfiguration] }
        )
    }

    // MARK: - Property

    /// - Parameters:
    ///   - model: The model with the other required properties set.
    ///   - keyPath: The documented property.
    ///   - values: All the values displayed side by side. If *nil*, only the selected value is displayed.
    ///   - modifiers: The modifiers added in the code.
    func property<Value: Hashable>(
        title: String,
        description: String,
        model: Model = .init(),
        keyPath: WritableKeyPath<Model, Value>,
        values: [Value]?,
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                TextFieldShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }

    static func boolName(_ value: Bool) -> String {
        value ? .yes : .no
    }
}
