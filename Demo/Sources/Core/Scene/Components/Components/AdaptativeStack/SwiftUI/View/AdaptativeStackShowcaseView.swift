//
//  AdaptativeStackShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The documentation page of the adaptative stack, with one section for each property.
/// The Spark adaptive stack is implemented directly by ``AdaptativeStackShowcaseComponentView``.
struct AdaptativeStackShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = AdaptativeStackShowcaseModel
    typealias Code = AdaptativeStackShowcaseCode

    // MARK: - Properties

    /// The model of the playground adaptative stack, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .adaptativeStackTitle,
            documentationLinks: AdaptativeStackDocumentationLinks(),
            componentView: {
                AdaptativeStackShowcaseComponentView(model: self.model)
            },
            configurationView: {
                AdaptativeStackShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension AdaptativeStackShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.regularPropertiesView()
        self.accessibilityPropertiesView()
    }

    @ViewBuilder
    func regularPropertiesView() -> some View {
        // Axis
        self.property(
            title: .adaptativeStackAxisTitle,
            description: .adaptativeStackAxisDescription,
            keyPath: \.axis,
            values: AdaptiveStackAxis.allCases,
            valueName: \.rawValue
        )

        // Alignment
        self.property(
            title: .adaptativeStackAlignmentTitle,
            description: .adaptativeStackAlignmentDescription,
            keyPath: \.alignment,
            values: AdaptiveStackAlignment.allCases,
            valueName: \.rawValue
        )

        // Spacing
        self.property(
            title: .adaptativeStackSpacingTitle,
            description: .adaptativeStackSpacingDescription,
            keyPath: \.spacing,
            values: [0, 8, 16],
            valueName: { "\(Int($0))" }
        )
    }

    @ViewBuilder
    func accessibilityPropertiesView() -> some View {
        // Show accessibility stack
        self.property(
            title: .adaptativeStackShowAccessibilityStackTitle,
            description: .adaptativeStackShowAccessibilityStackDescription,
            keyPath: \.showAccessibilityStack,
            values: [nil, false, true],
            valueName: { $0.map(Self.boolName) ?? .showcaseNone }
        )

        // Accessibility alignment
        self.property(
            title: .adaptativeStackAccessibilityAlignmentTitle,
            description: .adaptativeStackAccessibilityAlignmentDescription,
            model: Model(showAccessibilityStack: true),
            keyPath: \.accessibilityAlignment,
            values: AdaptiveStackAlignment.allCases,
            valueName: \.rawValue
        )

        // Accessibility spacing
        self.property(
            title: .adaptativeStackAccessibilitySpacingTitle,
            description: .adaptativeStackAccessibilitySpacingDescription,
            model: Model(showAccessibilityStack: true),
            keyPath: \.accessibilitySpacing,
            values: [0, 8, 16],
            valueName: { "\(Int($0))" }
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
                AdaptativeStackShowcaseComponentView(model: model.with(keyPath, value))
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
