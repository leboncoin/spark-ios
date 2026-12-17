//
//  ProgressTrackerShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkCommon
@_spi(SI_SPI) import SparkComponentProgressTracker

struct ProgressTrackerShowcaseComponentView: View {

    // MARK: - Type Alias

    private typealias Model = ProgressTrackerShowcaseModel

    // MARK: - Properties

    let model: ProgressTrackerShowcaseModel

    private var currentStep: Binding<Int> {
        Binding(
            get: { self.model.currentStep },
            set: { self.model.currentStep = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.component()
            .sparkTheme(self.model.theme.value)
            .sparkProgressTrackerIntent(self.model.intent)
            .sparkProgressTrackerVariant(self.model.variant)
            .sparkProgressTrackerIndicatorSize(self.model.indicatorSize.value)
            .sparkProgressTrackerIsSeparatorHidden(self.model.isSeparatorHidden)
            .sparkProgressTrackerIsUpcomingStepSelectable(self.model.isUpcomingStepSelectable)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func component() -> some View {
        switch self.model.orientation {
        // Horizontal (interactive)
        case .horizontal:
            SparkHProgressTracker(selection: self.currentStep) {
                self.items()
            }

        // Vertical (not interactive)
        case .vertical:
            SparkVProgressTracker(selection: self.model.currentStep) {
                self.items()
            }
        }
    }

    private func items() -> some View {
        ForEach(0..<self.model.numberOfSteps, id: \.self) { index in
            self.item(index: index)
                .disabled(self.model.disabledStep == index)
        }
    }

    @ViewBuilder
    private func item(index: Int) -> some View {
        let text = ProgressTrackerShowcaseLabel.text(index: index)

        switch (self.model.indicator.content(index: index), self.model.label) {
        // Custom indicator, no label
        case (nil, .none):
            SparkProgressTrackerItem(tag: index) {
                self.customIndicator()
            } label: {
                EmptyView()
            }

        // Custom indicator, text label
        case (nil, .text):
            SparkProgressTrackerItem(tag: index, text: text) {
                self.customIndicator()
            }

        // Custom indicator, custom label
        case (nil, .custom):
            SparkProgressTrackerItem(tag: index) {
                self.customIndicator()
            } label: {
                self.customLabel(text: text, index: index)
            }

        // Spec indicator, no label
        case (let indicator?, .none):
            SparkProgressTrackerItem(tag: index, indicator: indicator)

        // Spec indicator, text label
        case (let indicator?, .text):
            SparkProgressTrackerItem(tag: index, indicator: indicator, text: text)

        // Spec indicator, custom label
        case (let indicator?, .custom):
            SparkProgressTrackerItem(tag: index, indicator: indicator) {
                self.customLabel(text: text, index: index)
            }
        }
    }

    private func customIndicator() -> some View {
        Image(systemName: "star")
    }

    @ViewBuilder
    private func customLabel(text: String, index: Int) -> some View {
        switch self.model.orientation {
        case .horizontal:
            Text(text)
                .italic()
                .underline()

        case .vertical:
            SparkVStack(
                alignment: .leading,
                spacing: self.model.theme.value.layout.spacing.small
            ) {
                Text(text)
                    .bold()
                Text(ProgressTrackerShowcaseLabel.description(index: index))
                    .font(.body)
                Image(systemName: "photo")
            }
        }
    }
}
