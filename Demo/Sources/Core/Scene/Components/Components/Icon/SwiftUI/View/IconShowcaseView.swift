//
//  IconShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentIcon

/// The documentation page of the icon, with one section for each property.
/// The Spark icon is implemented directly by ``IconShowcaseComponentView``.
struct IconShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = IconShowcaseModel
    typealias Code = IconShowcaseCode

    // MARK: - Properties

    /// The model of the playground icon, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .iconTitle,
            documentationLinks: IconDocumentationLinks(),
            componentView: {
                IconShowcaseComponentView(model: self.model)
            },
            configurationView: {
                IconShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension IconShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Icon
        self.property(
            title: .iconIconTitle,
            description: .iconIconDescription,
            keyPath: \.icon,
            values: [.heartFill, .infoOutline, .check, .cross]
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .iconIntentTitle,
            description: .iconIntentDescription,
            keyPath: \.intent,
            values: IconDemoIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Custom intent color
        self.property(
            title: .iconCustomColorTitle,
            description: .iconCustomColorDescription,
            model: Model(intent: .custom),
            keyPath: \.intentCustomColorToken,
            values: [.accent, .main, .support, .error, .success],
            valueName: { $0.rawValue },
            modifiers: { _ in [.intent] }
        )

        // Size
        self.property(
            title: .iconSizeTitle,
            description: .iconSizeDescription,
            keyPath: \.size,
            values: IconDemoSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Custom size
        self.property(
            title: .iconCustomSizeTitle,
            description: .iconCustomSizeDescription,
            model: Model(size: .custom),
            keyPath: \.sizeCustomValue,
            values: [16, 40, 64],
            modifiers: { _ in [.size] }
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
                IconShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }
}
