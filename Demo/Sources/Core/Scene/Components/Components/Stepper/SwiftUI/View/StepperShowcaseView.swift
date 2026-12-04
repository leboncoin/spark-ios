//
//  StepperShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentStepper

/// The documentation page of the stepper, with one section for each property.
/// The Spark stepper is implemented directly by ``StepperShowcaseComponentView``.
struct StepperShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = StepperShowcaseModel
    typealias Code = StepperShowcaseCode

    // MARK: - Properties

    /// The model of the playground stepper, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .stepperTitle,
            documentationLinks: StepperDocumentationLinks(),
            componentView: {
                StepperShowcaseComponentView(model: self.model)
            },
            configurationView: {
                StepperShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension StepperShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.statePropertiesView()
        self.accessibilityPropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Format
        self.property(
            title: .stepperFormatTitle,
            description: .stepperFormatDescription,
            keyPath: \.format,
            values: [nil] + StepperFormat.allCases,
            valueName: { $0?.rawValue ?? .showcaseNone }
        )

        // Value
        self.property(
            title: .stepperValueTitle,
            description: .stepperValueDescription,
            keyPath: \.value,
            values: [0, 50, 100]
        )

        // Step
        self.property(
            title: .stepperStepTitle,
            description: .stepperStepDescription,
            keyPath: \.step,
            values: [1, 5, 10]
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Enabled
        self.property(
            title: .stepperEnabledTitle,
            description: .stepperEnabledDescription,
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
        )
    }

    @ViewBuilder
    func accessibilityPropertiesView() -> some View {
        // Accessibility labels
        self.property(
            title: .stepperAccessibilityLabelsTitle,
            description: .stepperAccessibilityLabelsDescription,
            model: Model(
                contextAccessibilityLabel: "Quantity",
                incrementAccessibilityLabel: "Add one",
                decrementAccessibilityLabel: "Remove one"
            ),
            keyPath: \.contextAccessibilityLabel,
            values: nil,
            valueName: { $0 },
            modifiers: { _ in [.contextAccessibilityLabel, .incrementAccessibilityLabel, .decrementAccessibilityLabel] }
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
                StepperShowcaseComponentView(model: model.with(keyPath, value))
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
