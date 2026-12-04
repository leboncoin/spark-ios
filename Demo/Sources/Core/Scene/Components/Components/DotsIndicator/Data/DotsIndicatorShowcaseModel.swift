//
//  DotsIndicatorShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDotsIndicator

/// The values used to display a dots indicator in the documentation page.
@Observable
final class DotsIndicatorShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var size: DotsIndicatorSize = .default
    var intent: DotsIndicatorIntent = .default
    var numberOfPages: Int = 5
    var currentPage: Int = 0
    var isInteractive: Bool = true

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
        self.accessibilityLabel.showInShowcase = true
    }

    convenience init(
        currentPage: Int = 0,
        isInteractive: Bool = true
    ) {
        self.init()
        self.currentPage = currentPage
        self.isInteractive = isInteractive
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? DotsIndicatorShowcaseModel else {
            return
        }

        self.size = model.size
        self.intent = model.intent
        self.numberOfPages = model.numberOfPages
        self.currentPage = model.currentPage
        self.isInteractive = model.isInteractive
    }
}
