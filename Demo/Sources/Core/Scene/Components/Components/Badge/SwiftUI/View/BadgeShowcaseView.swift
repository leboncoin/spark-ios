//
//  BadgeShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 26/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentBadge

/// The documentation page of the badge, with one section for each property.
/// The Spark badge is implemented directly by ``BadgeShowcaseComponentView``.
struct BadgeShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = BadgeShowcaseModel
    typealias Code = BadgeShowcaseCode

    // MARK: - Properties

    /// The model of the playground badge, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .badgeTitle,
            documentationLinks: BadgeDocumentationLinks(),
            componentView: {
                BadgeShowcaseComponentView(model: self.model)
            },
            configurationView: {
                BadgeShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension BadgeShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.attachPropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Is value
        self.property(
            title: .badgeIsValueTitle,
            description: .badgeIsValueDescription,
            keyPath: \.isValue,
            values: [false, true],
            valueName: Self.boolName
        )

        // Value
        self.property(
            title: .badgeValueTitle,
            description: .badgeValueDescription,
            keyPath: \.value,
            values: [0, 8, 42, 120]
        )

        // Unit
        self.property(
            title: .badgeUnitTitle,
            description: .badgeUnitDescription,
            keyPath: \.unit,
            values: ["", "€", "k"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .badgeIntentTitle,
            description: .badgeIntentDescription,
            keyPath: \.intent,
            values: BadgeIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Size
        self.property(
            title: .badgeSizeTitle,
            description: .badgeSizeDescription,
            keyPath: \.size,
            values: BadgeSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Border
        self.property(
            title: .badgeBorderTitle,
            description: .badgeBorderDescription,
            keyPath: \.isBorder,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isBorder] }
        )
    }

    @ViewBuilder
    func attachPropertiesView() -> some View {
        // Is attached
        self.property(
            title: .badgeIsAttachedTitle,
            description: .badgeIsAttachedDescription,
            keyPath: \.isAttached,
            values: [false, true],
            valueName: Self.boolName
        )

        // Position
        self.property(
            title: .badgePositionTitle,
            description: .badgePositionDescription,
            model: Model(isAttached: true),
            keyPath: \.position,
            values: BadgePosition.allCases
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
                BadgeShowcaseComponentView(model: model.with(keyPath, value))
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
