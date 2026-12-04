//
//  ProgressBarIndeterminateShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The documentation page of the indeterminate progress bar, with one section for each property.
/// The Spark indeterminate progress bar is implemented directly by ``ProgressBarIndeterminateShowcaseComponentView``.
struct ProgressBarIndeterminateShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ProgressBarIndeterminateShowcaseModel
    typealias Code = ProgressBarIndeterminateShowcaseCode

    // MARK: - Properties

    /// The model of the playground indeterminate progress bar, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .progressBarIndeterminateTitle,
            documentationLinks: ProgressBarIndeterminateDocumentationLinks(),
            componentView: {
                ProgressBarIndeterminateShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ProgressBarIndeterminateShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ProgressBarIndeterminateShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Is animated
        self.property(
            title: .progressBarIndeterminateIsAnimatedTitle,
            description: .progressBarIndeterminateIsAnimatedDescription,
            keyPath: \.isAnimated,
            values: [false, true],
            valueName: Self.boolName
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
                ProgressBarIndeterminateShowcaseComponentView(model: model.with(keyPath, value))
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
