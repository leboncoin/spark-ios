//
//  TextFieldShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextInput

/// The values used to display a text field in the documentation page.
@Observable
final class TextFieldShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var contentType: TextFieldContentType = .text
    var text: String = ""
    var placeholder: String = "My placeholder"
    var leftViewContentType: TextFieldSideViewContentType = .none
    var rightViewContentType: TextFieldSideViewContentType = .none
    var intent: TextFieldIntent = .default
    var isReadOnly: Bool = false
    var isSecure: Bool = false
    var clearMode: TextFieldClearMode = .default
    var leftAddonContentType: TextFieldSideViewContentType = .none
    var isLeftAddonPadding: Bool = false
    var isLeftAddonSeparator: Bool = false
    var rightAddonContentType: TextFieldSideViewContentType = .none
    var isRightAddonPadding: Bool = false
    var isRightAddonSeparator: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
        self.accessibilityLabel.showInShowcase = true
        self.accessibilityValue.showInShowcase = true
        self.accessibilityHint.showInShowcase = true
    }

    convenience init(
        text: String = "",
        clearMode: TextFieldClearMode = .default,
        leftAddonContentType: TextFieldSideViewContentType = .none
    ) {
        self.init()
        self.text = text
        self.clearMode = clearMode
        self.leftAddonContentType = leftAddonContentType
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? TextFieldShowcaseModel else {
            return
        }

        self.contentType = model.contentType
        self.text = model.text
        self.placeholder = model.placeholder
        self.leftViewContentType = model.leftViewContentType
        self.rightViewContentType = model.rightViewContentType
        self.intent = model.intent
        self.isReadOnly = model.isReadOnly
        self.isSecure = model.isSecure
        self.clearMode = model.clearMode
        self.leftAddonContentType = model.leftAddonContentType
        self.isLeftAddonPadding = model.isLeftAddonPadding
        self.isLeftAddonSeparator = model.isLeftAddonSeparator
        self.rightAddonContentType = model.rightAddonContentType
        self.isRightAddonPadding = model.isRightAddonPadding
        self.isRightAddonSeparator = model.isRightAddonSeparator
    }
}
