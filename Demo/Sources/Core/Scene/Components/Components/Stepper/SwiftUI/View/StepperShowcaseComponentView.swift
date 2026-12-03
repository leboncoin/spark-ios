//
//  StepperShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentStepper

/// The Spark stepper built from a ``StepperShowcaseModel``.
struct StepperShowcaseComponentView: View {

    // MARK: - Properties

    @Bindable var model: StepperShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.stepper()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }

    // MARK: - Stepper

    @ViewBuilder
    private func stepper() -> some View {
        switch self.model.format {
        // Without format
        case nil:
            SparkStepper(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step
            )
            .stepperShowcaseAccessibilityLabels(self.model)

        // Percent format
        case .percent:
            SparkStepper(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                format: .percent
            )
            .stepperShowcaseAccessibilityLabels(self.model)

        // Currency format
        case .currency:
            SparkStepper(
                value: self.floatValue,
                in: self.model.bounds.floatRange,
                step: Float(self.model.step),
                format: .currency(code: "EUR")
            )
            .stepperShowcaseAccessibilityLabels(self.model)
        }
    }

    // MARK: - Getter

    private var floatValue: Binding<Float> {
        .init(
            get: { Float(self.model.value) },
            set: { self.model.value = Int($0) }
        )
    }
}

// MARK: - Extension

private extension ClosedRange where Bound == Int {

    var floatRange: ClosedRange<Float> {
        Float(self.lowerBound)...Float(self.upperBound)
    }
}

private extension SparkStepper {

    func stepperShowcaseAccessibilityLabels(_ model: StepperShowcaseModel) -> Self {
        var stepper = self

        if !model.contextAccessibilityLabel.isEmpty {
            stepper = stepper.contextAccessibilityLabel(model.contextAccessibilityLabel)
        }

        if !model.incrementAccessibilityLabel.isEmpty {
            stepper = stepper.incrementAccessibilityLabel(model.incrementAccessibilityLabel)
        }

        if !model.decrementAccessibilityLabel.isEmpty {
            stepper = stepper.decrementAccessibilityLabel(model.decrementAccessibilityLabel)
        }

        return stepper
    }
}
