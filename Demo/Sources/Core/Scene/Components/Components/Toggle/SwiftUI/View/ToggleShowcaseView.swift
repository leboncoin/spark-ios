//
//  ToggleShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the toggle, with one section for each property.
/// The Spark toggle is implemented directly by ``ToggleShowcaseComponentView``.
struct ToggleShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ToggleShowcaseModel
    typealias Code = ToggleShowcaseCode

    // MARK: - Properties

    /// The model of the playground toggle, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .toggleTitle,
            documentationLinks: ToggleDocumentationLinks(),
            interaction: .selection { Self.boolName(self.model.isOn) },
            componentView: {
                ToggleShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ToggleShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ToggleShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content
        self.property(
            title: .toggleContentTitle,
            description: .toggleContentDescription,
            keyPath: \.content,
            values: ToggleShowcaseContent.allCases
        )

        // Text
        self.property(
            title: .toggleTextTitle,
            description: .toggleTextDescription,
            keyPath: \.text,
            values: nil,
            valueName: { $0 }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Is on
        self.property(
            title: .toggleIsOnTitle,
            description: .toggleIsOnDescription,
            keyPath: \.isOn,
            values: [false, true],
            valueName: Self.boolName
        )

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
                ToggleShowcaseComponentView(model: model.with(keyPath, value))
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
