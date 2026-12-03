//
//  StepperShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentStepper

/// The values used to display a stepper in the documentation page.
@Observable
final class StepperShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var format: StepperFormat?
    var value: Int = 5
    var step: Int = 1
    var lowerBound: Int = 0
    var upperBound: Int = 100
    var contextAccessibilityLabel: String = ""
    var incrementAccessibilityLabel: String = ""
    var decrementAccessibilityLabel: String = ""

    // MARK: - Getter

    var bounds: ClosedRange<Int> {
        guard self.upperBound > self.lowerBound else {
            return self.lowerBound...self.lowerBound + 1
        }

        return self.lowerBound...self.upperBound
    }

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    convenience init(
        contextAccessibilityLabel: String = "",
        incrementAccessibilityLabel: String = "",
        decrementAccessibilityLabel: String = ""
    ) {
        self.init()
        self.contextAccessibilityLabel = contextAccessibilityLabel
        self.incrementAccessibilityLabel = incrementAccessibilityLabel
        self.decrementAccessibilityLabel = decrementAccessibilityLabel
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? StepperShowcaseModel else {
            return
        }

        self.format = model.format
        self.value = model.value
        self.step = model.step
        self.lowerBound = model.lowerBound
        self.upperBound = model.upperBound
        self.contextAccessibilityLabel = model.contextAccessibilityLabel
        self.incrementAccessibilityLabel = model.incrementAccessibilityLabel
        self.decrementAccessibilityLabel = model.decrementAccessibilityLabel
    }
}
