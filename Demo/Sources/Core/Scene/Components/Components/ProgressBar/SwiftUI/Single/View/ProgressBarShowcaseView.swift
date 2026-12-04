//
//  ProgressBarShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The documentation page of the progress bar, with one section for each property.
/// The Spark progress bar is implemented directly by ``ProgressBarShowcaseComponentView``.
struct ProgressBarShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ProgressBarShowcaseModel
    typealias Code = ProgressBarShowcaseCode

    // MARK: - Properties

    /// The model of the playground progress bar, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .progressBarTitle,
            documentationLinks: ProgressBarDocumentationLinks(),
            componentView: {
                ProgressBarShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ProgressBarShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ProgressBarShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Value
        self.property(
            title: .progressBarValueTitle,
            description: .progressBarValueDescription,
            keyPath: \.value,
            values: [0, 25, 50, 75, 100],
            valueName: { "\($0) %" }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .progressBarIntentTitle,
            description: .progressBarIntentDescription,
            keyPath: \.intent,
            values: ProgressBarIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Shape
        self.property(
            title: .progressBarShapeTitle,
            description: .progressBarShapeDescription,
            keyPath: \.shape,
            values: ProgressBarShape.allCases,
            modifiers: { _ in [.shape] }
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
                ProgressBarShowcaseComponentView(model: model.with(keyPath, value))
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
