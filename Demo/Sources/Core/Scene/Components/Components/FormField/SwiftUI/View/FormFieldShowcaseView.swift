//
//  FormFieldShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFormField

/// The documentation page of the form field, with one section for each property.
/// The Spark form field is implemented directly by ``FormFieldShowcaseComponentView``.
struct FormFieldShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = FormFieldShowcaseModel
    typealias Code = FormFieldShowcaseCode

    // MARK: - Properties

    /// The model of the playground form field, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .formFieldTitle,
            documentationLinks: FormFieldDocumentationLinks(),
            componentView: {
                FormFieldShowcaseComponentView(model: self.model)
            },
            configurationView: {
                FormFieldShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension FormFieldShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.clearButtonPropertiesView()
        self.counterPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Component type
        self.property(
            title: .formFieldComponentTypeTitle,
            description: .formFieldComponentTypeDescription,
            keyPath: \.componentType,
            values: FormFieldComponentType.allCases,
            valueName: { $0.rawValue }
        )

        // Title
        self.property(
            title: .formFieldTitleTitle,
            description: .formFieldTitleDescription,
            keyPath: \.title,
            values: nil,
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Is required
        self.property(
            title: .formFieldIsRequiredTitle,
            description: .formFieldIsRequiredDescription,
            keyPath: \.isRequired,
            values: [false, true],
            valueName: Self.boolName
        )

        // Helper
        self.property(
            title: .formFieldHelperTitle,
            description: .formFieldHelperDescription,
            keyPath: \.helper,
            values: nil,
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Helper icon
        self.property(
            title: .formFieldHelperIconTitle,
            description: .formFieldHelperIconDescription,
            keyPath: \.helperIcon,
            values: [nil, .infoOutline],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Feedback state
        self.property(
            title: .formFieldFeedbackStateTitle,
            description: .formFieldFeedbackStateDescription,
            keyPath: \.feedbackState,
            values: FormFieldFeedbackState.allCases
        )
    }

    @ViewBuilder
    func clearButtonPropertiesView() -> some View {
        // Clear button icon
        self.property(
            title: .formFieldClearButtonIconTitle,
            description: .formFieldClearButtonIconDescription,
            keyPath: \.clearButtonIcon,
            values: [nil, .circleCrossOutline],
            valueName: { $0?.rawValue ?? .showcaseNone },
            modifiers: { $0.clearButtonIcon != nil ? [.clearButton] : [] }
        )

        // Clear button title
        self.property(
            title: .formFieldClearButtonTitleTitle,
            description: .formFieldClearButtonTitleDescription,
            model: Model(clearButtonIcon: .circleCrossOutline),
            keyPath: \.clearButtonTitle,
            values: ["", "Reset"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 },
            modifiers: { _ in [.clearButton] }
        )
    }

    @ViewBuilder
    func counterPropertiesView() -> some View {
        // Counter
        self.property(
            title: .formFieldCounterTitle,
            description: .formFieldCounterDescription,
            keyPath: \.isCounter,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { $0.isCounter ? [.counter] : [] }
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
                FormFieldShowcaseComponentView(model: model.with(keyPath, value))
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
