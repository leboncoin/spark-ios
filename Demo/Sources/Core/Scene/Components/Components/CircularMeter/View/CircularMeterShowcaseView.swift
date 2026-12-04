//
//  CircularMeterShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCircularMeter

/// The documentation page of the circular meter, with one section for each property.
/// The Spark circular meter is implemented directly by ``CircularMeterShowcaseComponentView``.
struct CircularMeterShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = CircularMeterShowcaseModel
    typealias Code = CircularMeterShowcaseCode

    // MARK: - Properties

    /// The model of the playground circular meter, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .circularMeterTitle,
            documentationLinks: CircularMeterDocumentationLinks(),
            componentView: {
                CircularMeterShowcaseComponentView(model: self.model)
            },
            configurationView: {
                CircularMeterShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension CircularMeterShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Value
        self.property(
            title: .circularMeterValueTitle,
            description: .circularMeterValueDescription,
            keyPath: \.value,
            values: [0.0, 0.33, 0.75, 1.0]
        )

        // Display type
        self.property(
            title: .circularMeterDisplayTypeTitle,
            description: .circularMeterDisplayTypeDescription,
            keyPath: \.displayType,
            values: CircularMeterDisplayType.allCases
        )

        // Value text
        self.property(
            title: .circularMeterValueTextTitle,
            description: .circularMeterValueTextDescription,
            keyPath: \.valueText,
            values: ["", "33%", "1/3"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Content text
        self.property(
            title: .circularMeterContentTextTitle,
            description: .circularMeterContentTextDescription,
            keyPath: \.contentText,
            values: ["", "Label"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Custom content
        self.property(
            title: .circularMeterCustomContentTitle,
            description: .circularMeterCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Icon
        self.property(
            title: .circularMeterIconTitle,
            description: .circularMeterIconDescription,
            model: Model(displayType: .icon),
            keyPath: \.icon,
            values: nil,
            valueName: { $0.rawValue }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .circularMeterIntentTitle,
            description: .circularMeterIntentDescription,
            keyPath: \.intent,
            values: CircularMeterIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Size
        self.property(
            title: .circularMeterSizeTitle,
            description: .circularMeterSizeDescription,
            keyPath: \.size,
            values: CircularMeterSize.allCases,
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
                CircularMeterShowcaseComponentView(model: model.with(keyPath, value))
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
