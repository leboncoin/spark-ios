//
//  RadioGroupShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the radio group, with one section for each property.
/// The Spark radio group is implemented directly by ``RadioGroupShowcaseComponentView``.
struct RadioGroupShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = RadioGroupShowcaseModel
    typealias Code = RadioGroupShowcaseCode

    // MARK: - Properties

    /// The model of the playground radio group, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .radioGroupTitle,
            documentationLinks: RadioButtonDocumentationLinks(),
            interaction: .selection { self.model.selectedID.map(self.model.text(id:)) },
            componentView: {
                RadioGroupShowcaseComponentView(model: self.model)
            },
            configurationView: {
                RadioGroupShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension RadioGroupShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.itemsPropertiesView()
        self.statePropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func itemsPropertiesView() -> some View {
        // Number of items
        self.property(
            title: .radioGroupNumberOfItemsTitle,
            description: .radioGroupNumberOfItemsDescription,
            keyPath: \.numberOfItems,
            values: [2, 3, 4]
        )

        // Selected ID
        self.property(
            title: .radioGroupSelectedIDTitle,
            description: .radioGroupSelectedIDDescription,
            keyPath: \.selectedID,
            values: [nil, 1, 2],
            valueName: { $0.map { "\($0)" } ?? .showcaseNone }
        )

        // Custom content
        self.property(
            title: .radioGroupCustomContentTitle,
            description: .radioGroupCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Long text
        self.property(
            title: .radioGroupLongTextTitle,
            description: .radioGroupLongTextDescription,
            keyPath: \.isLongText,
            values: [false, true],
            valueName: Self.boolName
        )

        // Disabled item
        self.property(
            title: .radioGroupDisabledItemTitle,
            description: .radioGroupDisabledItemDescription,
            keyPath: \.isLastItemDisabled,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .radioGroupIntentTitle,
            description: .radioGroupIntentDescription,
            keyPath: \.intent,
            values: RadioButtonIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Axis
        self.property(
            title: .radioGroupAxisTitle,
            description: .radioGroupAxisDescription,
            keyPath: \.axis,
            values: RadioGroupAxis.allCases,
            modifiers: { _ in [.axis] }
        )

        // Is animated
        self.property(
            title: .radioGroupIsAnimatedTitle,
            description: .radioGroupIsAnimatedDescription,
            keyPath: \.isAnimated,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isAnimated] }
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
                RadioGroupShowcaseComponentView(model: model.with(keyPath, value))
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
