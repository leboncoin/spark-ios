//
//  PopoverShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentPopover

/// The documentation page of the popover, with one section for each property.
/// The Spark popover is implemented directly by ``PopoverShowcaseComponentView``.
struct PopoverShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = PopoverShowcaseModel
    typealias Code = PopoverShowcaseCode

    // MARK: - Properties

    /// The model of the playground popover, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .popoverTitle,
            documentationLinks: PopoverDocumentationLinks(),
            componentView: {
                PopoverShowcaseComponentView(model: self.model)
            },
            configurationView: {
                PopoverShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension PopoverShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Text
        self.property(
            title: .popoverTextTitle,
            description: .popoverTextDescription,
            keyPath: \.text,
            values: nil
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .popoverIntentTitle,
            description: .popoverIntentDescription,
            keyPath: \.intent,
            values: PopoverIntent.allCases
        )

        // Arrow edge
        self.property(
            title: .popoverArrowEdgeTitle,
            description: .popoverArrowEdgeDescription,
            keyPath: \.arrowEdge,
            values: Edge.allCases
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
                PopoverShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }
}
