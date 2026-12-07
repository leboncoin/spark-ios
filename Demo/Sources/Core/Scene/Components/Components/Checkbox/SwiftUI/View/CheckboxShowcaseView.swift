//
//  CheckboxShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the checkbox, with one section for each property.
/// The Spark checkbox is implemented directly by ``CheckboxShowcaseComponentView``.
struct CheckboxShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = CheckboxShowcaseModel
    typealias Code = CheckboxShowcaseCode

    // MARK: - Properties

    /// The model of the playground checkbox, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .checkboxTitle,
            documentationLinks: CheckboxDocumentationLinks(),
            interaction: .selection { String(describing: self.model.selectionState) },
            componentView: {
                CheckboxShowcaseComponentView(model: self.model)
            },
            configurationView: {
                CheckboxShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension CheckboxShowcaseView {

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
            title: .checkboxContentTitle,
            description: .checkboxContentDescription,
            keyPath: \.content,
            values: CheckboxShowcaseContent.allCases
        )

        // Text
        self.property(
            title: .checkboxTextTitle,
            description: .checkboxTextDescription,
            keyPath: \.text,
            values: nil,
            valueName: { $0 }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Selection state
        self.property(
            title: .checkboxSelectionStateTitle,
            description: .checkboxSelectionStateDescription,
            keyPath: \.selectionState,
            values: CheckboxSelectionState.allCases
        )

        // Intent
        self.property(
            title: .checkboxIntentTitle,
            description: .checkboxIntentDescription,
            keyPath: \.intent,
            values: CheckboxIntent.allCases,
            modifiers: { _ in [.intent] }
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
                CheckboxShowcaseComponentView(model: model.with(keyPath, value))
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
