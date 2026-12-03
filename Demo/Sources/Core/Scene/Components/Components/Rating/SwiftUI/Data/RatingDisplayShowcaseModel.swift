//
//  RatingDisplayShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentRating

/// The values used to display a rating display in the documentation page.
@Observable
final class RatingDisplayShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var value: Double = 3.5
    var stars: RatingDisplayStars = .default
    var size: RatingDisplaySize = .default
    var valueText: String = ""
    var countText: String = ""
    var additionalText: String = ""
    var isCustomContent: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        valueText: String = "",
        countText: String = "",
        additionalText: String = ""
    ) {
        self.init()
        self.valueText = valueText
        self.countText = countText
        self.additionalText = additionalText
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? RatingDisplayShowcaseModel else {
            return
        }

        self.value = model.value
        self.stars = model.stars
        self.size = model.size
        self.valueText = model.valueText
        self.countText = model.countText
        self.additionalText = model.additionalText
        self.isCustomContent = model.isCustomContent
    }
}
