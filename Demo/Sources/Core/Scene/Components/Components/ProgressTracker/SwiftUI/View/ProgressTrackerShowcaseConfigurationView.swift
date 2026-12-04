//
//  ProgressTrackerShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The configuration of the playground progress tracker.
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
                self.pagesItemsView()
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
        EnumConfigurationItemView(
            name: "size",
            values: ProgressTrackerSize.allCases,
            selectedValue: self.$model.size
        )
        EnumConfigurationItemView(
            name: "orientation",
            values: ProgressTrackerOrientation.allCases,
            selectedValue: self.$model.orientation
        )

        if self.model.orientation == .horizontal {
            ToggleConfigurationItemView(name: "use full width", isOn: self.$model.useFullWidth)
        }

        EnumConfigurationItemView(
            name: "interaction",
            values: ProgressTrackerInteractionState.allCases,
            selectedValue: self.$model.interactionState
        )
        EnumConfigurationItemView(
            name: "content type",
            values: ProgressTrackerContentType.allCases,
            selectedValue: self.$model.contentType
        )
        ToggleConfigurationItemView(name: "show label", isOn: self.$model.showLabel)
        OptionalEnumConfigurationItemView(
            name: "completed indicator icon",
            values: Iconography.allCases,
            selectedValue: self.$model.completedIndicatorIcon
        )
        OptionalEnumConfigurationItemView(
            name: "current indicator icon",
            values: Iconography.allCases,
            selectedValue: self.$model.currentPageIndicatorIcon
        )
    }

    @ViewBuilder
    private func pagesItemsView() -> some View {
        Section("Pages") {
            StepperConfigurationItemView(
                name: "no. of pages",
                value: self.$model.numberOfPages,
                bounds: 2...5
            )
            StepperConfigurationItemView(
                name: "current page",
                value: self.$model.currentPageIndex,
                bounds: 0...(self.model.numberOfPages - 1)
            )
            StepperConfigurationItemView(
                name: "disabled page",
                value: self.disabledPageIndex,
                bounds: -1...(self.model.numberOfPages - 1)
            )
        }
    }

    // MARK: - Binding

    /// The disabled page index, -1 when no page is disabled.
    private var disabledPageIndex: Binding<Int> {
        Binding(
            get: { self.model.disabledPageIndex ?? -1 },
            set: { self.model.disabledPageIndex = $0 >= 0 ? $0 : nil }
        )
    }
}

#Preview {
    ProgressTrackerShowcaseConfigurationView(model: .init())
}
