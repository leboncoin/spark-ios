//
//  ToggleShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a toggle in the documentation page.
@Observable
final class ToggleShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var isOn: Bool = true
    var content: ToggleShowcaseContent = .text
    var text: String = "My Toggle"
    var secondText: String = "is amazing"

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        content: ToggleShowcaseContent = .text
    ) {
        self.init()
        self.content = content
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ToggleShowcaseModel else {
            return
        }

        self.isOn = model.isOn
        self.content = model.content
        self.text = model.text
        self.secondText = model.secondText
    }
}
