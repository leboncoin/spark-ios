//
//  TabShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTab

/// The values used to display a tab in the documentation page.
@Observable
final class TabShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: TabIntent = .default
    var size: TabSize = .default
    var apportionsSegmentWidthsByContent: Bool = false
    var contentType: TabShowcaseContentType = .default
    var isExtraLabel: Bool = false
    var numberOfItems: Int = 3
    var selection: Int = 1

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? TabShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.size = model.size
        self.apportionsSegmentWidthsByContent = model.apportionsSegmentWidthsByContent
        self.contentType = model.contentType
        self.isExtraLabel = model.isExtraLabel
        self.numberOfItems = model.numberOfItems
    }
}
