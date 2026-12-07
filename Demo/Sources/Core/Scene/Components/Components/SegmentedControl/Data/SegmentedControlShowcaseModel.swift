//
//  SegmentedControlShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedControl

/// The values used to display a segmented control in the documentation page.
@Observable
final class SegmentedControlShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var contentType: SegmentedControlContentType = .default
    var numberOfItems: Int = 3
    var selection: Int = 0
    var text: String = "Item"
    var icon: Iconography = .arrowRight
    var rowLength: Int = 4
    var isItemDisabled: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        numberOfItems: Int = 3
    ) {
        self.init()
        self.numberOfItems = numberOfItems
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? SegmentedControlShowcaseModel else {
            return
        }

        self.contentType = model.contentType
        self.numberOfItems = model.numberOfItems
        self.text = model.text
        self.icon = model.icon
        self.rowLength = model.rowLength
        self.isItemDisabled = model.isItemDisabled
    }
}
