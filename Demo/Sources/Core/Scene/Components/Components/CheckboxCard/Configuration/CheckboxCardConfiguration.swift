//
//  CheckboxCardConfiguration.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSelectionControls

class CheckboxCardConfiguration: ComponentConfiguration {

    // MARK: - Properties

    var intent: CheckboxIntent = .default
    var orientation: SelectionCardOrientation = .default
    var isCheckboxHidden: Bool = false
    var numberOfCards: Int = 3
    var showDescription: Bool = true
    var showAddon: Bool = false
    var isLastCardDisabled: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showConfiguration = true
        self.accessibilityLabel.showConfiguration = true
    }

    // MARK: - Methods

    override func random() {
        self.intent = .random
        self.orientation = .random
        self.isCheckboxHidden = .random()
        self.numberOfCards = Int.random(in: 2...4)
        self.showDescription = .random()
        self.showAddon = .random()
        self.isLastCardDisabled = .random()
    }
}
