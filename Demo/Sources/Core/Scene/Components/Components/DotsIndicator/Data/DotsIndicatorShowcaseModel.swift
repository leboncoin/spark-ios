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
    var isFollowingSwipe: Bool = false
    var position: CGFloat = 0
    var isAutomatic: Bool = false
    var autoInterval: Int = 3
    var isPaused: Bool = false
    var loop: DotsIndicatorLoop = .default

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
        self.accessibilityLabel.showInShowcase = true
    }

    convenience init(
        currentPage: Int = 0,
        isInteractive: Bool = true,
        isFollowingSwipe: Bool = false,
        position: CGFloat = 0,
        isAutomatic: Bool = false
    ) {
        self.init()
        self.currentPage = currentPage
        self.isInteractive = isInteractive
        self.isFollowingSwipe = isFollowingSwipe
        self.position = position
        self.isAutomatic = isAutomatic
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
        self.isFollowingSwipe = model.isFollowingSwipe
        self.position = model.position
        self.isAutomatic = model.isAutomatic
        self.autoInterval = model.autoInterval
        self.isPaused = model.isPaused
        self.loop = model.loop
    }
}
