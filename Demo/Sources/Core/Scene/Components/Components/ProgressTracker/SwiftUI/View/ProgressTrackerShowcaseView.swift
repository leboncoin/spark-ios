//
//  ProgressTrackerShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The documentation page of the progress tracker, with one section for each property.
/// The Spark progress tracker is implemented directly by ``ProgressTrackerShowcaseComponentView``.
struct ProgressTrackerShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ProgressTrackerShowcaseModel
    typealias Code = ProgressTrackerShowcaseCode

    // MARK: - Properties

    /// The orientation of the progress tracker (one demo page for each orientation).
    let orientation: ProgressTrackerOrientation

    /// The model of the playground progress tracker, updated from the configuration sheet.
    @State private var model: Model

    // MARK: - Initialization

    init(orientation: ProgressTrackerOrientation) {
        self.orientation = orientation
        self._model = State(initialValue: Model(orientation: orientation))
    }

    private var name: String {
        return switch self.orientation {
        case .horizontal: .progressTrackerHorizontalTitle
        case .vertical: .progressTrackerVerticalTitle
        }
    }

    /// Only the horizontal progress tracker is interactive.
    private var interaction: ComponentShowcaseInteraction? {
        return switch self.orientation {
        case .horizontal: .selection { ProgressTrackerShowcaseLabel.text(index: self.model.currentStep) }
        case .vertical: nil
        }
    }

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: self.name,
            documentationLinks: ProgressTrackerDocumentationLinks(),
            interaction: self.interaction,
            componentView: {
                ProgressTrackerShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ProgressTrackerShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ProgressTrackerShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Number of steps
        self.property(
            title: .progressTrackerNumberOfStepsTitle,
            description: .progressTrackerNumberOfStepsDescription,
            model: Model(orientation: self.orientation, currentStep: 0),
            keyPath: \.numberOfSteps,
            values: [2, 4, 6]
        )

        // Current step
        self.property(
            title: .progressTrackerCurrentStepTitle,
            description: .progressTrackerCurrentStepDescription,
            keyPath: \.currentStep,
            values: [0, 1, 3]
        )

        // Indicator
        self.property(
            title: .progressTrackerIndicatorContentTitle,
            description: .progressTrackerIndicatorContentDescription,
            keyPath: \.indicator,
            values: ProgressTrackerShowcaseIndicator.allCases,
            valueName: { $0.rawValue }
        )

        // Label
        self.property(
            title: .progressTrackerLabelTitle,
            description: .progressTrackerLabelDescription,
            keyPath: \.label,
            values: ProgressTrackerShowcaseLabel.allCases,
            valueName: { $0.rawValue }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .progressTrackerIntentTitle,
            description: .progressTrackerIntentDescription,
            keyPath: \.intent,
            values: ProgressTrackerIntent.allCases,
            modifiers: { _ in [.intent] }
        )

        // Variant
        self.property(
            title: .progressTrackerVariantTitle,
            description: .progressTrackerVariantDescription,
            keyPath: \.variant,
            values: ProgressTrackerVariant.allCases,
            modifiers: { _ in [.variant] }
        )

        // Indicator size (vertical only)
        if self.orientation == .vertical {
            self.property(
                title: .progressTrackerIndicatorSizeTitle,
                description: .progressTrackerIndicatorSizeDescription,
                keyPath: \.indicatorSize,
                values: ProgressTrackerShowcaseIndicatorSize.allCases,
                valueName: { $0.rawValue },
                modifiers: { _ in [.indicatorSize] }
            )
        }

        // Separator hidden
        self.property(
            title: .progressTrackerIsSeparatorHiddenTitle,
            description: .progressTrackerIsSeparatorHiddenDescription,
            keyPath: \.isSeparatorHidden,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isSeparatorHidden] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Disabled step
        self.property(
            title: .progressTrackerDisabledStepTitle,
            description: .progressTrackerDisabledStepDescription,
            keyPath: \.disabledStep,
            values: [nil, 0, 2],
            valueName: { $0.map { "\($0)" } ?? .showcaseNone }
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
        model: Model? = nil,
        keyPath: WritableKeyPath<Model, Value>,
        values: [Value]?,
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        let model = model ?? Model(orientation: self.orientation)

        return ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                ProgressTrackerShowcaseComponentView(model: model.with(keyPath, value))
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
