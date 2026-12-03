//
//  TagShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTag

/// The documentation page of the tag, with one section for each property.
/// The Spark tag is implemented directly by ``TagShowcaseComponentView``.
struct TagShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = TagShowcaseModel
    typealias Code = TagShowcaseCode

    // MARK: - Properties

    /// The model of the playground tag, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .tagTitle,
            documentationLinks: TagDocumentationLinks(),
            componentView: {
                TagShowcaseComponentView(model: self.model)
            },
            configurationView: {
                TagShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension TagShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Text
        self.property(
            title: .tagTextTitle,
            description: .tagTextDescription,
            keyPath: \.text,
            values: ["My Tag", ""],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Icon
        self.property(
            title: .tagIconTitle,
            description: .tagIconDescription,
            keyPath: \.icon,
            values: [nil, .check],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Custom content
        self.property(
            title: .tagCustomContentTitle,
            description: .tagCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .tagIntentTitle,
            description: .tagIntentDescription,
            keyPath: \.intent,
            values: TagIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Variant
        self.property(
            title: .tagVariantTitle,
            description: .tagVariantDescription,
            keyPath: \.variant,
            values: TagVariant.allCases,
            modifiers: { _ in [.variant] }
        )

        // Size
        self.property(
            title: .tagSizeTitle,
            description: .tagSizeDescription,
            keyPath: \.size,
            values: TagSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Highlighted
        self.property(
            title: .tagHighlightedTitle,
            description: .tagHighlightedDescription,
            keyPath: \.isHighlighted,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isHighlighted] }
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
                TagShowcaseComponentView(model: model.with(keyPath, value))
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
