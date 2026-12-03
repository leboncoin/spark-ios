//
//  CircularMeterShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCircularMeter

/// The Spark circular meter built from a ``CircularMeterShowcaseModel``.
struct CircularMeterShowcaseComponentView: View {

    // MARK: - Properties

    let model: CircularMeterShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.circularMeter()
            .sparkTheme(self.theme)
            .sparkCircularMeterIntent(self.model.intent)
            .sparkCircularMeterSize(self.model.size)
    }

    @ViewBuilder
    private func circularMeter() -> some View {
        switch self.model.displayType {
        case .text: self.textCircularMeter()
        case .icon: self.iconCircularMeter()
        case .image: self.imageCircularMeter()
        }
    }

    // MARK: - Text

    @ViewBuilder
    private func textCircularMeter() -> some View {
        switch (self.model.valueText.isEmpty, self.model.contentText.isEmpty, self.model.isCustomContent) {
        // No value text (percentage displayed)
        case (true, _, _):
            SparkCircularMeter(value: self.model.value)

        // Value text, no content text
        case (false, true, false):
            SparkCircularMeter(
                value: self.model.value,
                valueText: self.model.valueText
            )

        // Custom value label, no content label
        case (false, true, true):
            SparkCircularMeter(value: self.model.value) {
                self.customValueLabel()
            }

        // Value text and content text
        case (false, false, false):
            SparkCircularMeter(
                value: self.model.value,
                valueText: self.model.valueText,
                contentText: self.model.contentText
            )

        // Custom value label and custom content label
        case (false, false, true):
            SparkCircularMeter(
                value: self.model.value,
                valueLabel: {
                    self.customValueLabel()
                },
                contentLabel: {
                    self.customContentLabel()
                }
            )
        }
    }

    // MARK: - Icon

    @ViewBuilder
    private func iconCircularMeter() -> some View {
        switch (self.model.contentText.isEmpty, self.model.isCustomContent) {
        // Icon, no content text
        case (true, _):
            SparkCircularMeter(
                value: self.model.value,
                icon: Image(icon: self.model.icon)
            )

        // Icon and content text
        case (false, false):
            SparkCircularMeter(
                value: self.model.value,
                icon: Image(icon: self.model.icon),
                contentText: self.model.contentText
            )

        // Icon and custom content label
        case (false, true):
            SparkCircularMeter(
                value: self.model.value,
                icon: Image(icon: self.model.icon)
            ) {
                self.customContentLabel()
            }
        }
    }

    // MARK: - Image

    private func imageCircularMeter() -> some View {
        SparkCircularMeter(
            value: self.model.value,
            image: Image(.circleMeter)
        )
    }

    // MARK: - Custom Labels

    private func customValueLabel() -> some View {
        Text(self.model.valueText)
            .foregroundStyle(.green)
            .bold()
    }

    private func customContentLabel() -> some View {
        Text(self.model.contentText)
            .foregroundStyle(.orange)
            .italic()
    }
}
