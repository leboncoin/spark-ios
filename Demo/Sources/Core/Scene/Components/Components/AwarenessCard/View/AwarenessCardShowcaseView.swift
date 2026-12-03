//
//  AwarenessCardShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The documentation page of the awareness card, with one section for each property.
/// The Spark awareness card is implemented directly by ``AwarenessCardShowcaseComponentView``.
struct AwarenessCardShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = AwarenessCardShowcaseModel
    typealias Code = AwarenessCardShowcaseCode

    // MARK: - Properties

    /// The model of the playground awareness card, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .awarenessCardTitle,
            documentationLinks: AwarenessCardDocumentationLinks(),
            componentView: {
                AwarenessCardShowcaseComponentView(model: self.model)
            },
            configurationView: {
                AwarenessCardShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension AwarenessCardShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.actionPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content type
        self.property(
            title: .awarenessCardContentTypeTitle,
            description: .awarenessCardContentTypeDescription,
            keyPath: \.contentType,
            values: AwarenessCardContentType.allCases,
            valueName: { $0.rawValue }
        )

        // Custom content
        self.property(
            title: .awarenessCardCustomContentTitle,
            description: .awarenessCardCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Icon
        self.property(
            title: .awarenessCardIconTitle,
            description: .awarenessCardIconDescription,
            keyPath: \.icon,
            values: [nil, .infoOutline, .alertOutline, .warningOutline],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .awarenessCardIntentTitle,
            description: .awarenessCardIntentDescription,
            keyPath: \.intent,
            values: CardIntent.allCases,
            modifiers: { _ in [.intent] }
        )
    }

    @ViewBuilder
    func actionPropertiesView() -> some View {
        // Action
        self.property(
            title: .awarenessCardActionTitle,
            description: .awarenessCardActionDescription,
            keyPath: \.action,
            values: [nil] + AwarenessCardActionType.allCases,
            valueName: { $0.map { "\($0)" } ?? .showcaseNone }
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
                AwarenessCardShowcaseComponentView(model: model.with(keyPath, value))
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
