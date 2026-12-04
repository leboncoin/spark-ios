//
//  SliderShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSlider

/// The Spark slider built from a ``SliderShowcaseModel``.
struct SliderShowcaseComponentView: View {

    // MARK: - Properties

    @Bindable var model: SliderShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.slider()
            .sparkTheme(self.theme)
            .sparkSliderIntent(self.model.intent)
            .sparkSliderIsFloatingValueLabel(self.model.isFloatingValueLabel)
            .sparkSliderAccessibilityRangeValuesLabel(
                self.model.minValueText,
                max: self.model.maxValueText
            )
            .disabled(!self.model.isEnabled.value)
    }

    // MARK: - Slider

    @ViewBuilder
    private func slider() -> some View {
        switch (
            self.model.isStep,
            self.model.title.isEmpty,
            self.model.isValueLabel,
            self.model.isRangeValuesLabel
        ) {
        // Without step, no title, no value, no range values
        case (false, true, false, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds
            )

        // Without step, no title, no value, range values
        case (false, true, false, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // Without step, no title, value, no range values
        case (false, true, true, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                valueText: self.model.valueText
            )

        // Without step, no title, value, range values
        case (false, true, true, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                valueText: self.model.valueText,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // Without step, title, no value, no range values
        case (false, false, false, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                title: self.model.title
            )

        // Without step, title, no value, range values
        case (false, false, false, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                title: self.model.title,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // Without step, title, value, no range values
        case (false, false, true, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                title: self.model.title,
                valueText: self.model.valueText
            )

        // Without step, title, value, range values
        case (false, false, true, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                title: self.model.title,
                valueText: self.model.valueText,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // With step, no title, no value, no range values
        case (true, true, false, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step
            )

        // With step, no title, no value, range values
        case (true, true, false, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // With step, no title, value, no range values
        case (true, true, true, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                valueText: self.model.valueText
            )

        // With step, no title, value, range values
        case (true, true, true, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                valueText: self.model.valueText,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // With step, title, no value, no range values
        case (true, false, false, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                title: self.model.title
            )

        // With step, title, no value, range values
        case (true, false, false, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                title: self.model.title,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )

        // With step, title, value, no range values
        case (true, false, true, false):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                title: self.model.title,
                valueText: self.model.valueText
            )

        // With step, title, value, range values
        case (true, false, true, true):
            SparkSlider(
                value: self.$model.value,
                in: self.model.bounds,
                step: self.model.step,
                title: self.model.title,
                valueText: self.model.valueText,
                minValueText: self.model.minValueText,
                maxValueText: self.model.maxValueText
            )
        }
    }
}
