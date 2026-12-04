//
//  CheckboxShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a checkbox in the documentation page.
@Observable
final class CheckboxShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: CheckboxIntent = .default
    var selectionState: CheckboxSelectionState = .selected
    var content: CheckboxShowcaseContent = .text
    var text: String = "My Checkbox"
    var secondText: String = "is amazing"

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        content: CheckboxShowcaseContent = .text
    ) {
        self.init()
        self.content = content
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? CheckboxShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.selectionState = model.selectionState
        self.content = model.content
        self.text = model.text
        self.secondText = model.secondText
    }
}
