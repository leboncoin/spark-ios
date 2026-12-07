//
//  TextLinkShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextLink

/// The documentation page of the text link, with one section for each property.
/// The Spark text link is implemented directly by ``TextLinkShowcaseComponentView``.
struct TextLinkShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = TextLinkShowcaseModel
    typealias Code = TextLinkShowcaseCode

    // MARK: - Properties

    /// The model of the playground text link, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .textLinkTitle,
            documentationLinks: TextLinkDocumentationLinks(),
            interaction: .action,
            componentView: {
                TextLinkShowcaseComponentView(model: self.model)
            },
            configurationView: {
                TextLinkShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension TextLinkShowcaseView {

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
            title: .textLinkTextTitle,
            description: .textLinkTextDescription,
            keyPath: \.text,
            values: nil
        )

        // Icon
        self.property(
            title: .textLinkIconTitle,
            description: .textLinkIconDescription,
            keyPath: \.icon,
            values: [nil, .arrowRight],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Alignment
        self.property(
            title: .textLinkAlignmentTitle,
            description: .textLinkAlignmentDescription,
            model: Model(icon: .arrowRight),
            keyPath: \.alignment,
            values: TextLinkAlignment.allCases,
            modifiers: { _ in [.alignment] }
        )

        // Highlight range
        self.property(
            title: .textLinkHighlightRangeTitle,
            description: .textLinkHighlightRangeDescription,
            keyPath: \.isHighlightRange,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.highlightRange] }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .textLinkIntentTitle,
            description: .textLinkIntentDescription,
            keyPath: \.intent,
            values: TextLinkDemoIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Custom intent color
        self.property(
            title: .textLinkCustomColorTitle,
            description: .textLinkCustomColorDescription,
            model: Model(intent: .custom),
            keyPath: \.intentCustomColorToken,
            values: [.accent, .main, .support, .error, .success],
            valueName: { $0.rawValue },
            modifiers: { _ in [.intent] }
        )

        // Variant
        self.property(
            title: .textLinkVariantTitle,
            description: .textLinkVariantDescription,
            keyPath: \.variant,
            values: TextLinkVariant.allCases,
            modifiers: { _ in [.variant] }
        )

        // Typography
        self.property(
            title: .textLinkTypographyTitle,
            description: .textLinkTypographyDescription,
            keyPath: \.typography,
            values: TextLinkTypography.allCases,
            modifiers: { _ in [.typography] }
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
                TextLinkShowcaseComponentView(model: model.with(keyPath, value))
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
