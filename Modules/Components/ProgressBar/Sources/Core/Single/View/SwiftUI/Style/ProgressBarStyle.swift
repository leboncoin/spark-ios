//
//  ProgressBarStyle.swift
//  SparkComponentProgressBar
//
//  Created by robin.lemaire on 17/12/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

struct ProgressBarStyle: ProgressViewStyle {

    // MARK: - Properties

    /// *nil* for the determinate progress bar.
    private let isAnimated: Bool?

    // MARK: - Initialization

    /// Style of the determinate progress bar.
    init() {
        self.isAnimated = nil
    }

    /// Style of the indeterminate progress bar.
    init(isAnimated: Bool) {
        self.isAnimated = isAnimated
    }

    // MARK: - Body

    func makeBody(configuration: Configuration) -> some View {
        let progress = configuration.fractionCompleted ?? 0

        GeometryReader { geometry in
            Color.clear
                .progressBarTrack()
                .frame(width: geometry.size.width)
                .overlay(alignment: .leading) {

                    // Indicator
                    Color.clear
                        .progressBarIndicator()
                        .indicatorStyle(
                            isAnimated: self.isAnimated,
                            width: geometry.size.width * progress
                        )
                }
        }
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func indicatorStyle(
        isAnimated: Bool?,
        width: CGFloat
    ) -> some View {
        if let isAnimated {
            self.progressBarIndeterminateIndicator(isAnimated: isAnimated)
        } else {
            self.frame(size: width)
        }
    }
}
