//
//  ProgressTrackerShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

@Observable
final class ProgressTrackerShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var orientation: ProgressTrackerOrientation = .horizontal
    var intent: ProgressTrackerIntent = .support
    var variant: ProgressTrackerVariant = .tinted
    var indicatorSize: ProgressTrackerShowcaseIndicatorSize = .large
    var indicator: ProgressTrackerShowcaseIndicator = .automatic
    var label: ProgressTrackerShowcaseLabel = .text
    var numberOfSteps: Int = 4
    var currentStep: Int = 1
    var disabledStep: Int?
    var isSeparatorHidden: Bool = false
    var isUpcomingStepSelectable: Bool = true

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        orientation: ProgressTrackerOrientation = .horizontal,
        currentStep: Int = 1
    ) {
        self.init()
        self.orientation = orientation
        self.currentStep = currentStep
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ProgressTrackerShowcaseModel else {
            return
        }

        self.orientation = model.orientation
        self.intent = model.intent
        self.variant = model.variant
        self.indicatorSize = model.indicatorSize
        self.indicator = model.indicator
        self.label = model.label
        self.numberOfSteps = model.numberOfSteps
        self.currentStep = model.currentStep
        self.disabledStep = model.disabledStep
        self.isSeparatorHidden = model.isSeparatorHidden
        self.isUpcomingStepSelectable = model.isUpcomingStepSelectable
    }
}
