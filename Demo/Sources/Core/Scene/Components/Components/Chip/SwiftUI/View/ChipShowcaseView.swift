//
//  ChipShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentChip

/// The documentation page of the chip, with one section for each property.
/// The Spark chip is implemented directly by ``ChipShowcaseComponentView``.
struct ChipShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ChipShowcaseModel
    typealias Code = ChipShowcaseCode

    // MARK: - Properties

    /// The model of the playground chip, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .chipTitle,
            documentationLinks: ChipDocumentationLinks(),
            interaction: self.model.isAction ? .action : nil,
            componentView: {
                ChipShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ChipShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ChipShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Text
        self.property(
            title: .chipTextTitle,
            description: .chipTextDescription,
            keyPath: \.text,
            values: ["My Chip", ""],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Icon
        self.property(
            title: .chipIconTitle,
            description: .chipIconDescription,
            keyPath: \.icon,
            values: [nil, .heartOutline, .starOutline],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Custom label
        self.property(
            title: .chipCustomLabelTitle,
            description: .chipCustomLabelDescription,
            keyPath: \.isCustomLabel,
            values: [false, true],
            valueName: Self.boolName
        )

        // Extra content
        self.property(
            title: .chipExtraContentTitle,
            description: .chipExtraContentDescription,
            keyPath: \.isExtraContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Action
        self.property(
            title: .chipActionTitle,
            description: .chipActionDescription,
            keyPath: \.isAction,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .chipIntentTitle,
            description: .chipIntentDescription,
            keyPath: \.intent,
            values: ChipIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Variant
        self.property(
            title: .chipVariantTitle,
            description: .chipVariantDescription,
            keyPath: \.variant,
            values: ChipVariant.allCases,
            modifiers: { _ in [.variant] }
        )

        // Alignment
        self.property(
            title: .chipAlignmentTitle,
            description: .chipAlignmentDescription,
            keyPath: \.alignment,
            values: ChipAlignment.allCases,
            modifiers: { _ in [.alignment] }
        )

        // Size
        self.property(
            title: .chipSizeTitle,
            description: .chipSizeDescription,
            keyPath: \.size,
            values: ChipSize.allCases,
            modifiers: { _ in [.size] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Selected
        self.property(
            title: .chipSelectedTitle,
            description: .chipSelectedDescription,
            keyPath: \.isSelected,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isSelected] }
        )

        // Enabled
        self.property(
            title: .chipEnabledTitle,
            description: .chipEnabledDescription,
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
                ChipShowcaseComponentView(model: model.with(keyPath, value))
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
