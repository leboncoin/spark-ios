//
//  DividerShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentDivider

/// The values used to display a divider in the documentation page.
@Observable
final class DividerShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: DividerIntent = .default
    var axis: DividerAxis = .default
    var alignment: DividerAlignment = .default
    var text: String = "Divider"
    var isCustomContent: Bool = false
    var secondText: String = "is amazing"

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        text: String = "Divider",
        isCustomContent: Bool = false
    ) {
        self.init()
        self.text = text
        self.isCustomContent = isCustomContent
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? DividerShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.axis = model.axis
        self.alignment = model.alignment
        self.text = model.text
        self.isCustomContent = model.isCustomContent
        self.secondText = model.secondText
    }
}
