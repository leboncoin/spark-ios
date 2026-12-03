//
//  SliderShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSlider

/// The documentation page of the slider, with one section for each property.
/// The Spark slider is implemented directly by ``SliderShowcaseComponentView``.
struct SliderShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = SliderShowcaseModel
    typealias Code = SliderShowcaseCode

    // MARK: - Properties

    /// The model of the playground slider, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .sliderTitle,
            documentationLinks: SliderDocumentationLinks(),
            componentView: {
                SliderShowcaseComponentView(model: self.model)
            },
            configurationView: {
                SliderShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension SliderShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.valuePropertiesView()
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func valuePropertiesView() -> some View {
        // Value
        self.property(
            title: .sliderValueTitle,
            description: .sliderValueDescription,
            keyPath: \.value,
            values: [0, 0.5, 1],
            valueName: { Model.text($0) }
        )

        // Step
        self.property(
            title: .sliderIsStepTitle,
            description: .sliderIsStepDescription,
            keyPath: \.isStep,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Title
        self.property(
            title: .sliderTitleTitle,
            description: .sliderTitleDescription,
            keyPath: \.title,
            values: ["", "My title"],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Value label
        self.property(
            title: .sliderIsValueLabelTitle,
            description: .sliderIsValueLabelDescription,
            keyPath: \.isValueLabel,
            values: [false, true],
            valueName: Self.boolName
        )

        // Range values label
        self.property(
            title: .sliderIsRangeValuesLabelTitle,
            description: .sliderIsRangeValuesLabelDescription,
            keyPath: \.isRangeValuesLabel,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .sliderIntentTitle,
            description: .sliderIntentDescription,
            keyPath: \.intent,
            values: SliderIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Floating value label
        self.property(
            title: .sliderIsFloatingValueLabelTitle,
            description: .sliderIsFloatingValueLabelDescription,
            model: Model(isValueLabel: true),
            keyPath: \.isFloatingValueLabel,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isFloatingValueLabel] }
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
                SliderShowcaseComponentView(model: model.with(keyPath, value))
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
