//
//  CardShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The documentation page of the card, with one section for each property.
/// The Spark card is implemented directly by ``CardShowcaseComponentView``.
struct CardShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = CardShowcaseModel
    typealias Code = CardShowcaseCode

    // MARK: - Properties

    /// The model of the playground card, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .cardTitle,
            documentationLinks: CardDocumentationLinks(),
            interaction: self.model.isAction ? .action : nil,
            componentView: {
                CardShowcaseComponentView(model: self.model)
            },
            configurationView: {
                CardShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension CardShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.stylePropertiesView()
        self.contentPropertiesView()
        self.headerPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .cardIntentTitle,
            description: .cardIntentDescription,
            keyPath: \.intent,
            values: CardIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Variant
        self.property(
            title: .cardVariantTitle,
            description: .cardVariantDescription,
            keyPath: \.variant,
            values: CardVariant.allCases,
            modifiers: { _ in [.variant] }
        )

        // Highlighted
        self.property(
            title: .cardHighlightedTitle,
            description: .cardHighlightedDescription,
            keyPath: \.isHighlighted,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isHighlighted] }
        )
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Padding
        self.property(
            title: .cardPaddingTitle,
            description: .cardPaddingDescription,
            model: Model(headerType: .text),
            keyPath: \.padding,
            values: CardPadding.allCases,
            modifiers: { _ in [.padding] }
        )

        // Action
        self.property(
            title: .cardActionTitle,
            description: .cardActionDescription,
            keyPath: \.isAction,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func headerPropertiesView() -> some View {
        // Header type
        self.property(
            title: .cardHeaderTypeTitle,
            description: .cardHeaderTypeDescription,
            keyPath: \.headerType,
            values: [nil] + CardShowcaseHeaderType.allCases,
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Header position
        self.property(
            title: .cardHeaderPositionTitle,
            description: .cardHeaderPositionDescription,
            model: Model(headerType: .text),
            keyPath: \.headerPosition,
            values: CardHeaderPosition.allCases,
            modifiers: { _ in [.headerPosition] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Enabled
        self.property(
            title: .showcaseEnabledTitle,
            description: .showcaseEnabledDescription,
            model: Model(isAction: true),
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
                CardShowcaseComponentView(model: model.with(keyPath, value))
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
