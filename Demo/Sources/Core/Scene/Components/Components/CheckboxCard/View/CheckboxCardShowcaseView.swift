//
//  CheckboxCardShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the checkbox card, with one section for each property.
/// The Spark checkbox card group is implemented directly by ``CheckboxCardShowcaseComponentView``.
struct CheckboxCardShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = CheckboxCardShowcaseModel
    typealias Code = CheckboxCardShowcaseCode

    // MARK: - Properties

    /// The model of the playground checkbox card group, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .checkboxCardTitle,
            documentationLinks: CheckboxCardDocumentationLinks(),
            interaction: .selection { self.model.selection.sorted().map(self.model.title(tag:)).joinedOrNil() },
            componentView: {
                CheckboxCardShowcaseComponentView(model: self.model)
            },
            configurationView: {
                CheckboxCardShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension CheckboxCardShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.statePropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Number of cards
        self.property(
            title: .checkboxCardNumberOfCardsTitle,
            description: .checkboxCardNumberOfCardsDescription,
            keyPath: \.numberOfCards,
            values: [2, 3, 4]
        )

        // Slot
        self.property(
            title: .checkboxCardSlotTitle,
            description: .checkboxCardSlotDescription,
            keyPath: \.isSlot,
            values: [false, true],
            valueName: Self.boolName
        )

        // Description
        self.property(
            title: .checkboxCardDescriptionTitle,
            description: .checkboxCardDescriptionDescription,
            keyPath: \.isDescription,
            values: [true, false],
            valueName: Self.boolName
        )

        // Addon
        self.property(
            title: .checkboxCardAddonTitle,
            description: .checkboxCardAddonDescription,
            keyPath: \.isAddon,
            values: [false, true],
            valueName: Self.boolName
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

        // Disabled card
        self.property(
            title: .checkboxCardDisabledCardTitle,
            description: .checkboxCardDisabledCardDescription,
            keyPath: \.isLastCardDisabled,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .checkboxCardIntentTitle,
            description: .checkboxCardIntentDescription,
            keyPath: \.intent,
            values: CheckboxIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Orientation
        self.property(
            title: .checkboxCardOrientationTitle,
            description: .checkboxCardOrientationDescription,
            keyPath: \.orientation,
            values: SelectionCardOrientation.allCases,
            modifiers: { _ in [.orientation] }
        )

        // Checkbox hidden
        self.property(
            title: .checkboxCardCheckboxHiddenTitle,
            description: .checkboxCardCheckboxHiddenDescription,
            keyPath: \.isCheckboxHidden,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isCheckboxHidden] }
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
                CheckboxCardShowcaseComponentView(model: model.with(keyPath, value))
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
