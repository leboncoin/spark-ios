//
//  RadioButtonShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a radio button in the documentation page.
@Observable
final class RadioButtonShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: RadioButtonIntent = .default
    var isSelected: Bool = true
    var isAnimated: Bool = true
    var content: RadioButtonShowcaseContent = .text
    var text: String = "My RadioButton"
    var secondText: String = "is amazing"

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        content: RadioButtonShowcaseContent = .text
    ) {
        self.init()
        self.content = content
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? RadioButtonShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.isSelected = model.isSelected
        self.isAnimated = model.isAnimated
        self.content = model.content
        self.text = model.text
        self.secondText = model.secondText
    }
}
