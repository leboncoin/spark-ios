//
//  SnackbarShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSnackbar

/// The documentation page of the snackbar, with one section for each property.
/// The Spark snackbar is implemented directly by ``SnackbarShowcaseComponentView``.
struct SnackbarShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = SnackbarShowcaseModel
    typealias Code = SnackbarShowcaseCode

    // MARK: - Properties

    /// The model of the playground snackbar, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .snackbarTitle,
            documentationLinks: SnackbarDocumentationLinks(),
            componentView: {
                SnackbarShowcaseComponentView(model: self.model)
            },
            configurationView: {
                SnackbarShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension SnackbarShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.presentationPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Icon
        self.property(
            title: .snackbarIconTitle,
            description: .snackbarIconDescription,
            keyPath: \.icon,
            values: [nil, .infoOutline, .check],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Title
        self.property(
            title: .snackbarTitleTitle,
            description: .snackbarTitleDescription,
            keyPath: \.title,
            values: ["Title", ""],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Description
        self.property(
            title: .snackbarDescriptionTitle,
            description: .snackbarDescriptionDescription,
            keyPath: \.message,
            values: nil,
            valueName: { $0 }
        )

        // Custom content
        self.property(
            title: .snackbarCustomContentTitle,
            description: .snackbarCustomContentDescription,
            keyPath: \.isCustomContent,
            values: [false, true],
            valueName: Self.boolName
        )

        // Button
        self.property(
            title: .snackbarButtonTitle,
            description: .snackbarButtonDescription,
            keyPath: \.isButton,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .snackbarIntentTitle,
            description: .snackbarIntentDescription,
            keyPath: \.intent,
            values: SnackbarIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Alignment
        self.property(
            title: .snackbarAlignmentTitle,
            description: .snackbarAlignmentDescription,
            keyPath: \.alignment,
            values: SnackbarAlignment.allCases,
            modifiers: { _ in [.alignment] }
        )
    }

    @ViewBuilder
    func presentationPropertiesView() -> some View {
        // Direction
        self.property(
            title: .snackbarDirectionTitle,
            description: .snackbarDirectionDescription,
            keyPath: \.direction,
            values: SnackbarDirection.allCases,
            modifiers: { _ in [.direction] }
        )

        // Auto dismiss delay (presented from a button)
        self.property(
            title: .snackbarAutoDismissDelayTitle,
            description: .snackbarAutoDismissDelayDescription,
            model: Model(isInline: false),
            keyPath: \.autoDismissDelay,
            values: [nil] + SnackbarAutoDismissDelay.allCases,
            valueName: { $0.map { "\($0)" } ?? .showcaseNone }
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
                SnackbarShowcaseComponentView(model: model.with(keyPath, value))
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
