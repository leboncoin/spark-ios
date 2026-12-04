//
//  SpinnerShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSpinner

/// The documentation page of the spinner, with one section for each property.
/// The Spark spinner is implemented directly by ``SpinnerShowcaseComponentView``.
struct SpinnerShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = SpinnerShowcaseModel
    typealias Code = SpinnerShowcaseCode

    // MARK: - Properties

    /// The model of the playground spinner, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .spinnerTitle,
            documentationLinks: SpinnerDocumentationLinks(),
            componentView: {
                SpinnerShowcaseComponentView(model: self.model)
            },
            configurationView: {
                SpinnerShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension SpinnerShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.stylePropertiesView()
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .spinnerIntentTitle,
            description: .spinnerIntentDescription,
            keyPath: \.intent,
            values: SpinnerDemoIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Size
        self.property(
            title: .spinnerSizeTitle,
            description: .spinnerSizeDescription,
            keyPath: \.size,
            values: SpinnerSize.allCases,
            modifiers: { _ in [.size] }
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
                SpinnerShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }
}
