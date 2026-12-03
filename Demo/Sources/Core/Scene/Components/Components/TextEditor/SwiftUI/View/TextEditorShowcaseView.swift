//
//  TextEditorShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The documentation page of the text editor, with one section for each property.
/// The Spark text editor is implemented directly by ``TextEditorShowcaseComponentView``.
struct TextEditorShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = TextEditorShowcaseModel
    typealias Code = TextEditorShowcaseCode

    // MARK: - Properties

    /// The model of the playground text editor, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .textEditorTitle,
            documentationLinks: TextEditorDocumentationLinks(),
            componentView: {
                TextEditorShowcaseComponentView(model: self.model)
            },
            configurationView: {
                TextEditorShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension TextEditorShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Placeholder
        self.property(
            title: .textEditorPlaceholderTitle,
            description: .textEditorPlaceholderDescription,
            keyPath: \.placeholder,
            values: nil
        )

        // Text
        self.property(
            title: .textEditorTextTitle,
            description: .textEditorTextDescription,
            keyPath: \.text,
            values: ["", "Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit."],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .textEditorIntentTitle,
            description: .textEditorIntentDescription,
            keyPath: \.intent,
            values: TextEditorIntent.allCases,
            modifiers: { _ in [.intent] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Read only
        self.property(
            title: .textEditorReadOnlyTitle,
            description: .textEditorReadOnlyDescription,
            model: Model(text: "Lorem ipsum dolor sit amet."),
            keyPath: \.isReadOnly,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isReadOnly] }
        )

        // Enabled
        self.property(
            title: .textEditorEnabledTitle,
            description: .textEditorEnabledDescription,
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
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
                TextEditorShowcaseComponentView(model: model.with(keyPath, value))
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
