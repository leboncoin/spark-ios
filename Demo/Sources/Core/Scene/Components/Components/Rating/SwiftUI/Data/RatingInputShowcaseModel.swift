//
//  RatingInputShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The values used to display a rating input in the documentation page.
@Observable
final class RatingInputShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var value: Double = 3

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? RatingInputShowcaseModel else {
            return
        }

        self.value = model.value
    }
}
