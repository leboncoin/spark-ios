//
//  DotsIndicatorShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// The Spark dots indicator built from a ``DotsIndicatorShowcaseModel``.
struct DotsIndicatorShowcaseComponentView: View {

    // MARK: - Properties

    @Bindable var model: DotsIndicatorShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.dotsIndicator()
            .sparkTheme(self.theme)
            .sparkDotsIndicatorSize(self.model.size)
            .sparkDotsIndicatorIntent(self.model.intent)
            .disabled(!self.model.isEnabled.value)
            .accessibilityLabel(self.model.accessibilityLabel.value)
            .padding(8)
            // The surface intent must be displayed on a dark background
            .background(self.model.intent == .surface ? Color.black : Color.clear)
    }

    // MARK: - Dots Indicator

    @ViewBuilder
    private func dotsIndicator() -> some View {
        let position: CGFloat? = self.model.isFollowingSwipe ? self.model.position : nil

        switch (self.model.isAutomatic, self.model.isFollowingSwipe, self.model.isInteractive) {
        // Automatic (with an optional position)
        case (true, _, _):
            SparkDotsIndicator(
                numberOfPages: self.model.numberOfPages,
                currentPage: self.$model.currentPage,
                interval: .seconds(self.model.autoInterval),
                isPaused: self.model.isPaused,
                loop: self.model.loop,
                position: position
            )

        // Follows the swipe
        case (false, true, _):
            SparkDotsIndicator(
                numberOfPages: self.model.numberOfPages,
                position: self.model.position
            )

        // Interactive
        case (false, false, true):
            SparkDotsIndicator(
                numberOfPages: self.model.numberOfPages,
                currentPage: self.$model.currentPage
            )

        // Not interactive
        case (false, false, false):
            SparkDotsIndicator(
                numberOfPages: self.model.numberOfPages,
                currentPage: self.model.currentPage
            )
        }
    }
}
