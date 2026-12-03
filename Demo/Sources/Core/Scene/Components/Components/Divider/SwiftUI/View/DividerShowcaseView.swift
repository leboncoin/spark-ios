//
//  DividerShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDivider

/// The documentation page of the divider, with one section for each property.
/// The Spark divider is implemented directly by ``DividerShowcaseComponentView``.
struct DividerShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = DividerShowcaseModel
    typealias Code = DividerShowcaseCode

    // MARK: - Properties

    /// The model of the playground divider, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .dividerTitle,
            documentationLinks: DividerDocumentationLinks(),
            componentView: {
                DividerShowcaseComponentView(model: self.model)
            },
            configurationView: {
                DividerShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension DividerShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Text
        self.property(
            title: .dividerTextTitle,
            description: .dividerTextDescription,
            keyPath: \.text,
            values: ["", "Divider"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Custom content
        self.property(
            title: .dividerCustomContentTitle,
            description: .dividerCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .dividerIntentTitle,
            description: .dividerIntentDescription,
            keyPath: \.intent,
            values: DividerIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Axis
        self.property(
            title: .dividerAxisTitle,
            description: .dividerAxisDescription,
            keyPath: \.axis,
            values: DividerAxis.allCases,
            modifiers: { _ in [.axis] }
        )

        // Alignment
        self.property(
            title: .dividerAlignmentTitle,
            description: .dividerAlignmentDescription,
            keyPath: \.alignment,
            values: DividerAlignment.allCases,
            modifiers: { _ in [.alignment] }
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
                DividerShowcaseComponentView(model: model.with(keyPath, value))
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
