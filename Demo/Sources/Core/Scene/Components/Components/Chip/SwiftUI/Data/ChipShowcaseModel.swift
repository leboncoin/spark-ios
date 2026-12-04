//
//  ChipShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentChip

/// The values used to display a chip in the documentation page.
@Observable
final class ChipShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: ChipIntent = .default
    var variant: ChipVariant = .default
    var alignment: ChipAlignment = .default
    var size: ChipSize = .default
    var text: String = "My Chip"
    var icon: Iconography? = .heartOutline
    var isCustomLabel: Bool = false
    var isExtraContent: Bool = false
    var badgeValue: Int = 8
    var isAction: Bool = true
    var isSelected: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ChipShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.variant = model.variant
        self.alignment = model.alignment
        self.size = model.size
        self.text = model.text
        self.icon = model.icon
        self.isCustomLabel = model.isCustomLabel
        self.isExtraContent = model.isExtraContent
        self.badgeValue = model.badgeValue
        self.isAction = model.isAction
        self.isSelected = model.isSelected
    }
}
