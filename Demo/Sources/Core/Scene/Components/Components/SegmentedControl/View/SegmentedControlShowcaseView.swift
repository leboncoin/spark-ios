//
//  SegmentedControlShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedControl

/// The documentation page of the segmented control, with one section for each property.
/// The Spark segmented control is implemented directly by ``SegmentedControlShowcaseComponentView``.
struct SegmentedControlShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = SegmentedControlShowcaseModel
    typealias Code = SegmentedControlShowcaseCode

    // MARK: - Properties

    /// The model of the playground segmented control, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .segmentedControlTitle,
            documentationLinks: SegmentedControlDocumentationLinks(),
            interaction: .selection { "\(self.model.text) \(self.model.selection + 1)" },
            componentView: {
                SegmentedControlShowcaseComponentView(model: self.model)
            },
            configurationView: {
                SegmentedControlShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension SegmentedControlShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.layoutPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content type
        self.property(
            title: .segmentedControlContentTypeTitle,
            description: .segmentedControlContentTypeDescription,
            keyPath: \.contentType,
            values: SegmentedControlContentType.multipleCases
        )

        // Number of items
        self.property(
            title: .segmentedControlNumberOfItemsTitle,
            description: .segmentedControlNumberOfItemsDescription,
            keyPath: \.numberOfItems,
            values: [2, 3, 4]
        )
    }

    @ViewBuilder
    func layoutPropertiesView() -> some View {
        // Row length
        self.property(
            title: .segmentedControlRowLengthTitle,
            description: .segmentedControlRowLengthDescription,
            model: Model(numberOfItems: 6),
            keyPath: \.rowLength,
            values: [0, 3, 4],
            modifiers: { _ in [.rowLength] },
            componentMaxWidth: 400
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Disabled item
        self.property(
            title: .segmentedControlIsItemDisabledTitle,
            description: .segmentedControlIsItemDisabledDescription,
            keyPath: \.isItemDisabled,
            values: [false, true],
            valueName: Self.boolName
        )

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
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] },
        componentMaxWidth: CGFloat = .showcaseScrollComponentMaxWidth
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                SegmentedControlShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            },
            componentMaxWidth: componentMaxWidth
        )
    }

    static func boolName(_ value: Bool) -> String {
        value ? .yes : .no
    }
}
