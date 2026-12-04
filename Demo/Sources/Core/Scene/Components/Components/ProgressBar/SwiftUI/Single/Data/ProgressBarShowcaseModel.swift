//
//  ProgressBarShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The values used to display a progress bar in the documentation page.
@Observable
final class ProgressBarShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: ProgressBarIntent = .default
    var shape: ProgressBarShape = .default
    var value: Int = 50

    // MARK: - Initialization

    required init() {
        super.init()
    }

    // MARK: - Getter

    /// The value between 0 and 1 used by the progress bar.
    func cgFloatValue() -> CGFloat {
        CGFloat(self.value) / 100
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ProgressBarShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.shape = model.shape
        self.value = model.value
    }
}
