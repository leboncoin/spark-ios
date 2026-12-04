//
//  DotsIndicatorShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// The documentation page of the dots indicator, with one section for each property.
/// The Spark dots indicator is implemented directly by ``DotsIndicatorShowcaseComponentView``.
struct DotsIndicatorShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = DotsIndicatorShowcaseModel
    typealias Code = DotsIndicatorShowcaseCode

    // MARK: - Properties

    /// The model of the playground dots indicator, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .dotsIndicatorTitle,
            documentationLinks: DotsIndicatorDocumentationLinks(),
            componentView: {
                DotsIndicatorShowcaseComponentView(model: self.model)
            },
            configurationView: {
                DotsIndicatorShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension DotsIndicatorShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Number of pages
        self.property(
            title: .dotsIndicatorNumberOfPagesTitle,
            description: .dotsIndicatorNumberOfPagesDescription,
            keyPath: \.numberOfPages,
            values: [3, 5, 7]
        )

        // Current page
        self.property(
            title: .dotsIndicatorCurrentPageTitle,
            description: .dotsIndicatorCurrentPageDescription,
            model: Model(isInteractive: false),
            keyPath: \.currentPage,
            values: [0, 2, 4]
        )

        // Interactive
        self.property(
            title: .dotsIndicatorInteractiveTitle,
            description: .dotsIndicatorInteractiveDescription,
            keyPath: \.isInteractive,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Size
        self.property(
            title: .dotsIndicatorSizeTitle,
            description: .dotsIndicatorSizeDescription,
            keyPath: \.size,
            values: DotsIndicatorSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Intent
        self.property(
            title: .dotsIndicatorIntentTitle,
            description: .dotsIndicatorIntentDescription,
            keyPath: \.intent,
            values: DotsIndicatorIntent.allCases,
            modifiers: { _ in [.intent] }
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
                DotsIndicatorShowcaseComponentView(model: model.with(keyPath, value))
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
