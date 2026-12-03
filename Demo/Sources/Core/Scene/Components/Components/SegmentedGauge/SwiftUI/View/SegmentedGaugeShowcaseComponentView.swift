//
//  SegmentedGaugeShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedGauge

/// The Spark segmented gauge built from a ``SegmentedGaugeShowcaseModel``.
struct SegmentedGaugeShowcaseComponentView: View {

    // MARK: - Properties

    let model: SegmentedGaugeShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.segmentedGauge()
            .sparkTheme(self.theme)
            .sparkSegmentedGaugeType(self.model.realType)
            .sparkSegmentedGaugeSegments(self.model.segments)
            .sparkSegmentedGaugeSize(self.model.size)
            .sparkSegmentedGaugeAlignment(self.model.alignment)
            .sparkSegmentedGaugeWithMarker(self.model.withMarker)
    }

    // MARK: - Segmented Gauge

    @ViewBuilder
    private func segmentedGauge() -> some View {
        switch (self.model.isTitle, self.model.isCustomTitle, self.model.isCustomDescription) {
        // No title, text description
        case (false, _, false):
            SparkSegmentedGauge(self.model.descriptionText)

        // No title, custom description
        case (false, _, true):
            SparkSegmentedGauge(
                descriptionLabel: {
                    self.customLabel(self.model.descriptionText)
                }
            )

        // Text title, text description
        case (true, false, false):
            SparkSegmentedGauge(
                self.model.title,
                description: self.model.descriptionText
            )

        // Text title, custom description
        case (true, false, true):
            SparkSegmentedGauge(
                self.model.title,
                descriptionLabel: {
                    self.customLabel(self.model.descriptionText)
                }
            )

        // Custom title, text description
        case (true, true, false):
            SparkSegmentedGauge(
                self.model.descriptionText,
                titleLabel: {
                    self.customLabel(self.model.title)
                }
            )

        // Custom title, custom description
        case (true, true, true):
            SparkSegmentedGauge(
                titleLabel: {
                    self.customLabel(self.model.title)
                },
                descriptionLabel: {
                    self.customLabel(self.model.descriptionText)
                }
            )
        }
    }

    // MARK: - Custom Label

    private func customLabel(_ text: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
            Text(text)
        }
    }
}
