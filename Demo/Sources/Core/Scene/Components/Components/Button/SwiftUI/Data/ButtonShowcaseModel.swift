//
//  ButtonShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentButton

/// The values used to display a button in the documentation page.
@Observable
final class ButtonShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var contentType: ButtonShowcaseContentType = .default
    var title: String = "My Button"
    var icon: Iconography = .arrowRight
    var isMenu: Bool = false
    var appearance: ButtonAppearance? = .default
    var intent: ButtonIntent = .default
    var variant: ButtonVariant = .default
    var shape: ButtonShape = .default
    var size: ButtonSize = .default
    var alignment: ButtonAlignment = .default
    var contentVisibility: ButtonContentVisibility = .default
    var isLoading: Bool = false
    var isFullWidth: Bool = false
    var hasFeedback: Bool = false
    var removeStyles: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
        self.accessibilityLabel.showInShowcase = true
    }

    convenience init(
        contentType: ButtonShowcaseContentType = .default,
        appearance: ButtonAppearance? = .default
    ) {
        self.init()
        self.contentType = contentType
        self.appearance = appearance
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ButtonShowcaseModel else {
            return
        }

        self.contentType = model.contentType
        self.title = model.title
        self.icon = model.icon
        self.isMenu = model.isMenu
        self.appearance = model.appearance
        self.intent = model.intent
        self.variant = model.variant
        self.shape = model.shape
        self.size = model.size
        self.alignment = model.alignment
        self.contentVisibility = model.contentVisibility
        self.isLoading = model.isLoading
        self.isFullWidth = model.isFullWidth
        self.hasFeedback = model.hasFeedback
        self.removeStyles = model.removeStyles
    }
}
