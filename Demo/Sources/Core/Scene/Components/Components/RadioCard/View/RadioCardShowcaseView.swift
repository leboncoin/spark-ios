//
//  RadioCardShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The documentation page of the radio card, with one section for each property.
/// The Spark radio card group is implemented directly by ``RadioCardShowcaseComponentView``.
struct RadioCardShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = RadioCardShowcaseModel
    typealias Code = RadioCardShowcaseCode

    // MARK: - Properties

    /// The model of the playground radio card group, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .radioCardTitle,
            documentationLinks: RadioCardDocumentationLinks(),
            interaction: .selection { self.model.title(tag: self.model.selection) },
            componentView: {
                RadioCardShowcaseComponentView(model: self.model)
            },
            configurationView: {
                RadioCardShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension RadioCardShowcaseView {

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
            title: .radioCardNumberOfCardsTitle,
            description: .radioCardNumberOfCardsDescription,
            keyPath: \.numberOfCards,
            values: [2, 3, 4]
        )

        // Slot
        self.property(
            title: .radioCardSlotTitle,
            description: .radioCardSlotDescription,
            keyPath: \.isSlot,
            values: [false, true],
            valueName: Self.boolName
        )

        // Description
        self.property(
            title: .radioCardDescriptionTitle,
            description: .radioCardDescriptionDescription,
            keyPath: \.isDescription,
            values: [true, false],
            valueName: Self.boolName
        )

        // Addon
        self.property(
            title: .radioCardAddonTitle,
            description: .radioCardAddonDescription,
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
            title: .radioCardDisabledCardTitle,
            description: .radioCardDisabledCardDescription,
            keyPath: \.isLastCardDisabled,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .radioCardIntentTitle,
            description: .radioCardIntentDescription,
            keyPath: \.intent,
            values: RadioButtonIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Orientation
        self.property(
            title: .radioCardOrientationTitle,
            description: .radioCardOrientationDescription,
            keyPath: \.orientation,
            values: SelectionCardOrientation.allCases,
            modifiers: { _ in [.orientation] }
        )

        // RadioButton hidden
        self.property(
            title: .radioCardRadioButtonHiddenTitle,
            description: .radioCardRadioButtonHiddenDescription,
            keyPath: \.isRadioButtonHidden,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isRadioButtonHidden] }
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
                RadioCardShowcaseComponentView(model: model.with(keyPath, value))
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
