//
//  CircularMeterShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCircularMeter

/// The values used to display a circular meter in the documentation page.
@Observable
final class CircularMeterShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: CircularMeterIntent = .default
    var size: CircularMeterSize = .default
    var value: Double = 0.33
    var displayType: CircularMeterDisplayType = .default
    var isCustomContent: Bool = false
    var valueText: String = "33%"
    var contentText: String = "Label"
    var icon: Iconography = .heartFill

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        displayType: CircularMeterDisplayType = .default
    ) {
        self.init()
        self.displayType = displayType
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? CircularMeterShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.size = model.size
        self.value = model.value
        self.displayType = model.displayType
        self.isCustomContent = model.isCustomContent
        self.valueText = model.valueText
        self.contentText = model.contentText
        self.icon = model.icon
    }
}
