//
//  ProgressTrackerShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The Spark progress tracker built from a ``ProgressTrackerShowcaseModel``.
struct ProgressTrackerShowcaseComponentView: View {

    // MARK: - Type Alias

    private typealias Model = ProgressTrackerShowcaseModel

    // MARK: - Properties

    let model: ProgressTrackerShowcaseModel

    private var currentPageIndex: Binding<Int> {
        Binding(
            get: { self.model.currentPageIndex },
            set: { self.model.currentPageIndex = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.component()
            .interactionState(self.model.interactionState)
            .useFullWidth(self.model.useFullWidth)
            .completedIndicatorImage(.init(icon: self.model.completedIndicatorIcon))
            .demoDisabledPage(self.model)
            .demoContentType(self.model)
            .demoCurrentPageIndicatorImage(self.model)
            .disabled(!self.model.isEnabled.value)
    }

    private func component() -> ProgressTrackerView {
        switch self.model.showLabel {
        // With labels
        case true:
            ProgressTrackerView(
                theme: self.model.theme.value,
                intent: self.model.intent,
                variant: self.model.variant,
                size: self.model.size,
                labels: self.model.labels,
                orientation: self.model.orientation,
                currentPageIndex: self.currentPageIndex
            )

        // Without labels
        case false:
            ProgressTrackerView(
                theme: self.model.theme.value,
                intent: self.model.intent,
                variant: self.model.variant,
                size: self.model.size,
                numberOfPages: self.model.numberOfPages,
                orientation: self.model.orientation,
                currentPageIndex: self.currentPageIndex
            )
        }
    }
}

// MARK: - Extension

private extension ProgressTrackerView {

    func demoDisabledPage(_ model: ProgressTrackerShowcaseModel) -> Self {
        if let index = model.disabledPageIndex, index < model.numberOfPages {
            self.disable(true, forIndex: index)
        } else {
            self
        }
    }

    func demoCurrentPageIndicatorImage(_ model: ProgressTrackerShowcaseModel) -> Self {
        if let icon = model.currentPageIndicatorIcon {
            self.currentPageIndicatorImage(.init(icon: icon), forIndex: model.currentPageIndex)
        } else {
            self
        }
    }

    func demoContentType(_ model: ProgressTrackerShowcaseModel) -> Self {
        switch model.contentType {
        // Default page number
        case .page:
            return self.showDefaultPageNumber(true)

        // Nothing
        case .none:
            return self.showDefaultPageNumber(false)

        // Text
        case .text:
            var copy = self
            for index in 0..<model.numberOfPages {
                copy = copy.indicatorLabel(
                    ProgressTrackerShowcaseModel.indicatorText(index),
                    forIndex: index
                )
            }
            return copy

        // Icon
        case .icon:
            var copy = self
            for index in 0..<model.numberOfPages {
                copy = copy.indicatorImage(
                    .init(icon: ProgressTrackerShowcaseModel.indicatorIcon),
                    forIndex: index
                )
            }
            return copy
        }
    }
}
