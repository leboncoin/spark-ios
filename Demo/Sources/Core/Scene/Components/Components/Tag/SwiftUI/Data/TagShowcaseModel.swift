//
//  TagShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTag

/// The values used to display a tag in the documentation page.
@Observable
final class TagShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: TagIntent = .default
    var variant: TagVariant = .default
    var size: TagSize = .default
    var isHighlighted: Bool = false
    var icon: Iconography? = .check
    var text: String = "My Tag"
    var isCustomContent: Bool = false
    var secondText: String = "is amazing"

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        isCustomContent: Bool = false
    ) {
        self.init()
        self.isCustomContent = isCustomContent
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? TagShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.variant = model.variant
        self.size = model.size
        self.isHighlighted = model.isHighlighted
        self.icon = model.icon
        self.text = model.text
        self.isCustomContent = model.isCustomContent
        self.secondText = model.secondText
    }
}
