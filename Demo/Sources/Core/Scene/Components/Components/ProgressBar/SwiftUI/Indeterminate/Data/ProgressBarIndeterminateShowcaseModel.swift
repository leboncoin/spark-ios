//
//  ProgressBarIndeterminateShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressBar

/// The values used to display a indeterminate progress bar in the documentation page.
@Observable
final class ProgressBarIndeterminateShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: ProgressBarIntent = .default
    var shape: ProgressBarShape = .default
    var isAnimated: Bool = true

    // MARK: - Initialization

    required init() {
        super.init()
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ProgressBarIndeterminateShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.shape = model.shape
        self.isAnimated = model.isAnimated
    }
}
