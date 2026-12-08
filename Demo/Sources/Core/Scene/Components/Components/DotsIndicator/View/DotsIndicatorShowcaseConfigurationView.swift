//
//  DotsIndicatorShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// The configuration of the playground dots indicator.
struct DotsIndicatorShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: DotsIndicatorShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                DotsIndicatorShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "size",
            values: DotsIndicatorSize.allCases,
            selectedValue: self.$model.size
        )
        EnumConfigurationItemView(
            name: "intent",
            values: DotsIndicatorIntent.allCases,
            selectedValue: self.$model.intent
        )
        StepperConfigurationItemView(
            name: "number of pages",
            value: self.$model.numberOfPages,
            bounds: 1...10,
            step: 1
        )
        StepperConfigurationItemView(
            name: "current page",
            value: self.$model.currentPage,
            bounds: 0...max(self.model.numberOfPages - 1, 0),
            step: 1
        )
        if !self.model.isAutomatic && !self.model.isFollowingSwipe {
            ToggleConfigurationItemView(
                name: "is interactive",
                isOn: self.$model.isInteractive
            )
        }
        ToggleConfigurationItemView(
            name: "is following swipe (position)",
            isOn: self.$model.isFollowingSwipe
        )
        if self.model.isFollowingSwipe {
            SliderConfigurationItemView(
                name: "position",
                selectedValue: self.$model.position,
                range: 0...CGFloat(max(self.model.numberOfPages - 1, 0)),
                step: 0.05,
                showValue: true
            )
        }
        ToggleConfigurationItemView(
            name: "is automatic",
            isOn: self.$model.isAutomatic
        )
        if self.model.isAutomatic {
            StepperConfigurationItemView(
                name: "interval (seconds)",
                value: self.$model.autoInterval,
                bounds: 1...10,
                step: 1
            )
            ToggleConfigurationItemView(
                name: "is paused",
                isOn: self.$model.isPaused
            )
            EnumConfigurationItemView(
                name: "loop",
                values: DotsIndicatorLoop.allCases,
                selectedValue: self.$model.loop
            )
        }
    }
}

#Preview {
    DotsIndicatorShowcaseConfigurationView(model: .init())
}
