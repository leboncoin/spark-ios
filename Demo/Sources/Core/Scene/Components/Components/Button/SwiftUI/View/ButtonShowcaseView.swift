//
//  ButtonShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentButton

/// The documentation page of the button, with one section for each property.
/// The Spark button is implemented directly by ``ButtonShowcaseComponentView``.
struct ButtonShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ButtonShowcaseModel
    typealias Code = ButtonShowcaseCode

    // MARK: - Properties

    /// The model of the playground button, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .buttonTitle,
            documentationLinks: ButtonDocumentationLinks(),
            interaction: .action,
            componentView: {
                ButtonShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ButtonShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ButtonShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.layoutPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content type
        self.property(
            title: .buttonContentTypeTitle,
            description: .buttonContentTypeDescription,
            keyPath: \.contentType,
            values: ButtonShowcaseContentType.allCases
        )

        // Menu
        self.property(
            title: .buttonMenuTitle,
            description: .buttonMenuDescription,
            keyPath: \.isMenu,
            values: [false, true],
            valueName: Self.boolName
        )

        // Content visibility
        self.property(
            title: .buttonContentVisibilityTitle,
            description: .buttonContentVisibilityDescription,
            keyPath: \.contentVisibility,
            values: ButtonContentVisibility.allCases,
            modifiers: { _ in [.contentVisibility] }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Appearance
        self.property(
            title: .buttonAppearanceTitle,
            description: .buttonAppearanceDescription,
            keyPath: \.appearance,
            values: ButtonAppearance.allCases,
            valueName: { $0.map { String(describing: $0) } ?? .showcaseNone },
            modifiers: { _ in [.appearance] }
        )

        // Intent
        self.property(
            title: .buttonIntentTitle,
            description: .buttonIntentDescription,
            model: Model(appearance: nil),
            keyPath: \.intent,
            values: ButtonIntent.allCases,
            modifiers: { _ in [.intent, .variant] }
        )

        // Variant
        self.property(
            title: .buttonVariantTitle,
            description: .buttonVariantDescription,
            model: Model(appearance: nil),
            keyPath: \.variant,
            values: ButtonVariant.allCases,
            modifiers: { _ in [.intent, .variant] }
        )

        // Shape
        self.property(
            title: .buttonShapeTitle,
            description: .buttonShapeDescription,
            keyPath: \.shape,
            values: ButtonShape.allCases,
            modifiers: { _ in [.shape] }
        )
    }

    @ViewBuilder
    func layoutPropertiesView() -> some View {
        // Size
        self.property(
            title: .buttonSizeTitle,
            description: .buttonSizeDescription,
            keyPath: \.size,
            values: ButtonSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Alignment
        self.property(
            title: .buttonAlignmentTitle,
            description: .buttonAlignmentDescription,
            model: Model(contentType: .titleAndImage),
            keyPath: \.alignment,
            values: ButtonAlignment.allCases,
            modifiers: { _ in [.alignment] }
        )

        // Max width
        self.property(
            title: .buttonMaxWidthTitle,
            description: .buttonMaxWidthDescription,
            keyPath: \.isFullWidth,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.maxWidth] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Loading
        self.property(
            title: .buttonLoadingTitle,
            description: .buttonLoadingDescription,
            keyPath: \.isLoading,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isLoading] }
        )

        // Feedback
        self.property(
            title: .buttonFeedbackTitle,
            description: .buttonFeedbackDescription,
            keyPath: \.hasFeedback,
            values: nil,
            valueName: Self.boolName,
            modifiers: { _ in [.hasFeedback] }
        )

        // Remove styles
        self.property(
            title: .buttonRemoveStylesTitle,
            description: .buttonRemoveStylesDescription,
            keyPath: \.removeStyles,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.removeStyles] }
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
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                ButtonShowcaseComponentView(model: model.with(keyPath, value))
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
