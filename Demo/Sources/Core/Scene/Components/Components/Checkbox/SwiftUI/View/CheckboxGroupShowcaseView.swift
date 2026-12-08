//
//  CheckboxGroupShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the checkbox group, with one section for each property.
/// The Spark checkbox group is implemented directly by ``CheckboxGroupShowcaseComponentView``.
struct CheckboxGroupShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = CheckboxGroupShowcaseModel
    typealias Code = CheckboxGroupShowcaseCode

    // MARK: - Properties

    /// The model of the playground checkbox group, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .checkboxGroupTitle,
            documentationLinks: CheckboxDocumentationLinks(),
            interaction: .selection { self.model.selectedIDs.sorted().map(self.model.text(id:)).joinedOrNil() },
            componentView: {
                CheckboxGroupShowcaseComponentView(model: self.model)
            },
            configurationView: {
                CheckboxGroupShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension CheckboxGroupShowcaseView {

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
            title: .checkboxGroupNumberOfItemsTitle,
            description: .checkboxGroupNumberOfItemsDescription,
            keyPath: \.numberOfItems,
            values: [2, 3, 4]
        )

        // Custom content
        self.property(
            title: .checkboxGroupCustomContentTitle,
            description: .checkboxGroupCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Long text
        self.property(
            title: .checkboxGroupLongTextTitle,
            description: .checkboxGroupLongTextDescription,
            keyPath: \.isLongText,
            values: [false, true],
            valueName: Self.boolName
        )

        // Disabled item
        self.property(
            title: .checkboxGroupDisabledItemTitle,
            description: .checkboxGroupDisabledItemDescription,
            keyPath: \.isLastItemDisabled,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .checkboxGroupIntentTitle,
            description: .checkboxGroupIntentDescription,
            keyPath: \.intent,
            values: CheckboxIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Axis
        self.property(
            title: .checkboxGroupAxisTitle,
            description: .checkboxGroupAxisDescription,
            keyPath: \.axis,
            values: CheckboxGroupAxis.allCases,
            modifiers: { _ in [.axis] }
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
                CheckboxGroupShowcaseComponentView(model: model.with(keyPath, value))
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
