//
//  SliderShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSlider

/// The values used to display a slider in the documentation page.
@Observable
final class SliderShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: SliderIntent = .default
    var value: Float = 0.5
    var isStep: Bool = true
    var title: String = "My title"
    var isValueLabel: Bool = true
    var isRangeValuesLabel: Bool = true
    var isFloatingValueLabel: Bool = false

    // MARK: - Constants

    let bounds: ClosedRange<Float> = 0...1
    let step: Float = 0.1

    // MARK: - Getter

    var valueText: String {
        Self.text(self.value)
    }

    var minValueText: String {
        Self.text(self.bounds.lowerBound)
    }

    var maxValueText: String {
        Self.text(self.bounds.upperBound)
    }

    static func text(_ value: Float) -> String {
        String(format: "%.1f", value)
    }

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    convenience init(
        isValueLabel: Bool = true
    ) {
        self.init()
        self.isValueLabel = isValueLabel
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? SliderShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.value = model.value
        self.isStep = model.isStep
        self.title = model.title
        self.isValueLabel = model.isValueLabel
        self.isRangeValuesLabel = model.isRangeValuesLabel
        self.isFloatingValueLabel = model.isFloatingValueLabel
    }
}
