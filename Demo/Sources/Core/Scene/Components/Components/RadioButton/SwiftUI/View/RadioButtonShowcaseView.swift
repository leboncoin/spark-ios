//
//  RadioButtonShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the radio button, with one section for each property.
/// The Spark radio button is implemented directly by ``RadioButtonShowcaseComponentView``.
struct RadioButtonShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = RadioButtonShowcaseModel
    typealias Code = RadioButtonShowcaseCode

    // MARK: - Properties

    /// The model of the playground radio button, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .radioButtonTitle,
            documentationLinks: RadioButtonDocumentationLinks(),
            interaction: .selection { Self.boolName(self.model.isSelected) },
            componentView: {
                RadioButtonShowcaseComponentView(model: self.model)
            },
            configurationView: {
                RadioButtonShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension RadioButtonShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.statePropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content
        self.property(
            title: .radioButtonContentTitle,
            description: .radioButtonContentDescription,
            keyPath: \.content,
            values: RadioButtonShowcaseContent.allCases
        )

        // Text
        self.property(
            title: .radioButtonTextTitle,
            description: .radioButtonTextDescription,
            keyPath: \.text,
            values: nil,
            valueName: { $0 }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Is selected
        self.property(
            title: .radioButtonIsSelectedTitle,
            description: .radioButtonIsSelectedDescription,
            keyPath: \.isSelected,
            values: [false, true],
            valueName: Self.boolName
        )

        // Intent
        self.property(
            title: .radioButtonIntentTitle,
            description: .radioButtonIntentDescription,
            keyPath: \.intent,
            values: RadioButtonIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Is animated
        self.property(
            title: .radioButtonIsAnimatedTitle,
            description: .radioButtonIsAnimatedDescription,
            keyPath: \.isAnimated,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isAnimated] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Enabled
        self.property(
            title: .showcaseEnabledTitle,
            description: .showcaseEnabledDescription,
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
                RadioButtonShowcaseComponentView(model: model.with(keyPath, value))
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
