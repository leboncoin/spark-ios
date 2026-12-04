//
//  RatingDisplayShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The documentation page of the rating display, with one section for each property.
/// The Spark rating display is implemented directly by ``RatingDisplayShowcaseComponentView``.
struct RatingDisplayShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = RatingDisplayShowcaseModel
    typealias Code = RatingDisplayShowcaseCode

    // MARK: - Properties

    /// The model of the playground rating display, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .ratingDisplayTitle,
            documentationLinks: RatingDocumentationLinks(),
            componentView: {
                RatingDisplayShowcaseComponentView(model: self.model)
            },
            configurationView: {
                RatingDisplayShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension RatingDisplayShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Value
        self.property(
            title: .ratingDisplayValueTitle,
            description: .ratingDisplayValueDescription,
            keyPath: \.value,
            values: [0, 2.5, 3.75, 5]
        )

        // Value text
        self.property(
            title: .ratingDisplayValueTextTitle,
            description: .ratingDisplayValueTextDescription,
            keyPath: \.valueText,
            values: ["", "3.5"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Count text
        self.property(
            title: .ratingDisplayCountTextTitle,
            description: .ratingDisplayCountTextDescription,
            model: Model(valueText: "3.5"),
            keyPath: \.countText,
            values: ["", "12"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Additional text
        self.property(
            title: .ratingDisplayAdditionalTextTitle,
            description: .ratingDisplayAdditionalTextDescription,
            model: Model(valueText: "3.5"),
            keyPath: \.additionalText,
            values: ["", "Very good"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Custom content
        self.property(
            title: .ratingDisplayCustomContentTitle,
            description: .ratingDisplayCustomContentDescription,
            model: Model(valueText: "3.5", countText: "12"),
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Stars
        self.property(
            title: .ratingDisplayStarsTitle,
            description: .ratingDisplayStarsDescription,
            keyPath: \.stars,
            values: RatingDisplayStars.allCases,
            modifiers: { _ in [.stars] }
        )

        // Size
        self.property(
            title: .ratingDisplaySizeTitle,
            description: .ratingDisplaySizeDescription,
            model: Model(valueText: "3.5"),
            keyPath: \.size,
            values: RatingDisplaySize.allCases,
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
                RatingDisplayShowcaseComponentView(model: model.with(keyPath, value))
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
