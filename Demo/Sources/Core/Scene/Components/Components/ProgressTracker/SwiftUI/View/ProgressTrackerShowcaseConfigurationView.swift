//
//  ProgressTrackerShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

struct ProgressTrackerShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: ProgressTrackerShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                ProgressTrackerShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            },
            otherSectionItemsView: {
                self.stepsItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "intent",
            values: ProgressTrackerIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "variant",
            values: ProgressTrackerVariant.allCases,
            selectedValue: self.$model.variant
        )

        if self.model.orientation == .vertical {
            EnumConfigurationItemView(
                name: "indicator size",
                values: ProgressTrackerShowcaseIndicatorSize.allCases,
                selectedValue: self.$model.indicatorSize
            )
        }

        EnumConfigurationItemView(
            name: "indicator",
            values: ProgressTrackerShowcaseIndicator.allCases,
            selectedValue: self.$model.indicator
        )
        EnumConfigurationItemView(
            name: "label",
            values: ProgressTrackerShowcaseLabel.allCases,
            selectedValue: self.$model.label
        )
        ToggleConfigurationItemView(
            name: "is separator hidden",
            isOn: self.$model.isSeparatorHidden
        )

        if self.model.orientation == .horizontal {
            ToggleConfigurationItemView(
                name: "is upcoming step selectable",
                isOn: self.$model.isUpcomingStepSelectable
            )
        }
    }

    @ViewBuilder
    private func stepsItemsView() -> some View {
        Section("Steps") {
            StepperConfigurationItemView(
                name: "no. of steps",
                value: self.$model.numberOfSteps,
                bounds: 2...6
            )
            StepperConfigurationItemView(
                name: "current step",
                value: self.$model.currentStep,
                bounds: 0...(self.model.numberOfSteps - 1)
            )
            StepperConfigurationItemView(
                name: "disabled step",
                value: self.disabledStep,
                bounds: -1...(self.model.numberOfSteps - 1)
            )
        }
    }

    // MARK: - Binding

    /// The disabled step index, -1 when no step is disabled.
    private var disabledStep: Binding<Int> {
        Binding(
            get: { self.model.disabledStep ?? -1 },
            set: { self.model.disabledStep = $0 >= 0 ? $0 : nil }
        )
    }
}

#Preview {
    ProgressTrackerShowcaseConfigurationView(model: .init(orientation: .horizontal))
}
