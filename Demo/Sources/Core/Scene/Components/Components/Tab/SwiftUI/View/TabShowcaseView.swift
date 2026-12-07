//
//  TabShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTab

/// The documentation page of the tab, with one section for each property.
/// The Spark tab is implemented directly by ``TabShowcaseComponentView``.
struct TabShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = TabShowcaseModel
    typealias Code = TabShowcaseCode

    // MARK: - Properties

    /// The model of the playground tab, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .tabTitle,
            documentationLinks: TabDocumentationLinks(),
            interaction: .selection { "Item \(self.model.selection)" },
            componentView: {
                TabShowcaseComponentView(model: self.model)
            },
            configurationView: {
                TabShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension TabShowcaseView {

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
            title: .tabContentTitle,
            description: .tabContentDescription,
            keyPath: \.contentType,
            values: TabShowcaseContentType.allCases,
            valueName: { $0.rawValue }
        )

        // Extra label
        self.property(
            title: .tabExtraLabelTitle,
            description: .tabExtraLabelDescription,
            keyPath: \.isExtraLabel,
            values: [false, true],
            valueName: Self.boolName
        )

        // Number of items
        self.property(
            title: .tabNumberOfItemsTitle,
            description: .tabNumberOfItemsDescription,
            keyPath: \.numberOfItems,
            values: [2, 3, 4]
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .tabIntentTitle,
            description: .tabIntentDescription,
            keyPath: \.intent,
            values: TabIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Size
        self.property(
            title: .tabSizeTitle,
            description: .tabSizeDescription,
            keyPath: \.size,
            values: TabSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Apportions segment widths by content
        self.property(
            title: .tabApportionsSegmentWidthsByContentTitle,
            description: .tabApportionsSegmentWidthsByContentDescription,
            keyPath: \.apportionsSegmentWidthsByContent,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.apportionsSegmentWidthsByContent] }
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
                TabShowcaseComponentView(model: model.with(keyPath, value))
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
