//
//  ProgressTrackerIndicator.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkResources

/// The indicator of a step: the spec content (icon, text) or a custom view.
struct ProgressTrackerIndicator<Slot>: View where Slot: View {

    // MARK: - Properties

    let content: ProgressTrackerIndicatorContent
    let slot: (() -> Slot)?

    @Environment(\.theme) private var theme
    @Environment(\.progressTrackerIndicatorSize) private var size
    @Environment(\.progressTrackerStep) private var step

    // MARK: - View

    var body: some View {
        ZStack {
            if self.theme.size.isIndicatorContentVisible(self.size) {
                self.contentView()
            }
        }
        .progressTrackerIndicator()
        .accessibilityIdentifier(ProgressTrackerAccessibilityIdentifier.indicator(forIndex: self.step.index))
    }

    @ViewBuilder
    private func contentView() -> some View {
        if let slot {
            slot()
        } else {
            switch self.content {
            case .automatic:
                if self.step.status == .completed {
                    self.icon(Image(spark: \.check))
                } else {
                    Text("\(self.step.index + 1)")
                }
            case .empty:
                EmptyView()
            case .icon(let image):
                self.icon(image)
            case .text(let text):
                Text(text)
            }
        }
    }

    private func icon(_ image: Image) -> some View {
        image
            .resizable()
            .scaledToFit()
            .progressTrackerIndicatorIcon()
    }
}
