//
//  TextEditorShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The values used to display a text editor in the documentation page.
@Observable
final class TextEditorShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var placeholder: String = "My placeholder"
    var text: String = ""
    var intent: TextEditorIntent = .default
    var isReadOnly: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
        self.accessibilityLabel.showInShowcase = true
        self.accessibilityValue.showInShowcase = true
        self.accessibilityHint.showInShowcase = true
    }

    convenience init(text: String) {
        self.init()
        self.text = text
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? TextEditorShowcaseModel else {
            return
        }

        self.placeholder = model.placeholder
        self.text = model.text
        self.intent = model.intent
        self.isReadOnly = model.isReadOnly
    }
}
