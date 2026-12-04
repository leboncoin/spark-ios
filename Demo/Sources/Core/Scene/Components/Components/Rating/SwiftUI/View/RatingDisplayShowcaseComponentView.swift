//
//  RatingDisplayShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The Spark rating display built from a ``RatingDisplayShowcaseModel``.
struct RatingDisplayShowcaseComponentView: View {

    // MARK: - Properties

    let model: RatingDisplayShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.ratingDisplay()
            .sparkTheme(self.theme)
            .sparkRatingDisplayStars(self.model.stars)
            .sparkRatingDisplaySize(self.model.size)
    }

    // MARK: - Rating Display

    @ViewBuilder
    private func ratingDisplay() -> some View {
        let value = self.model.value
        let valueText = self.model.valueText
        let countText = self.model.countText
        let additionalText = self.model.additionalText

        switch (valueText.isEmpty, countText.isEmpty, additionalText.isEmpty, self.model.isCustomContent) {
        // Without value text
        case (true, _, _, _):
            SparkRatingDisplay(value: value)

        // Value text only
        case (false, true, true, false):
            SparkRatingDisplay(
                value: value,
                text: valueText
            )

        // Value label only
        case (false, true, true, true):
            SparkRatingDisplay(
                value: value,
                label: {
                    self.customLabel(valueText)
                }
            )

        // Value and count texts
        case (false, false, true, false):
            SparkRatingDisplay(
                value: value,
                valueText: valueText,
                countText: countText
            )

        // Value and count labels
        case (false, false, true, true):
            SparkRatingDisplay(
                value: value,
                valueLabel: {
                    self.customLabel(valueText)
                },
                countLabel: {
                    self.customLabel(countText)
                }
            )

        // Value and additional texts
        case (false, true, false, false):
            SparkRatingDisplay(
                value: value,
                valueText: valueText,
                additionalText: additionalText
            )

        // Value and additional labels
        case (false, true, false, true):
            SparkRatingDisplay(
                value: value,
                valueLabel: {
                    self.customLabel(valueText)
                },
                additionalLabel: {
                    self.customLabel(additionalText)
                }
            )

        // Value, count and additional texts
        case (false, false, false, false):
            SparkRatingDisplay(
                value: value,
                valueText: valueText,
                countText: countText,
                additionalText: additionalText
            )

        // Value, count and additional labels
        case (false, false, false, true):
            SparkRatingDisplay(
                value: value,
                valueLabel: {
                    self.customLabel(valueText)
                },
                countLabel: {
                    self.customLabel(countText)
                },
                additionalLabel: {
                    self.customLabel(additionalText)
                }
            )
        }
    }

    // MARK: - Custom Label

    private func customLabel(_ text: String) -> some View {
        Label(text, systemImage: "star.bubble")
    }
}
