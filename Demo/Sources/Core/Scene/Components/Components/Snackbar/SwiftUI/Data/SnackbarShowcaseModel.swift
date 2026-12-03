//
//  SnackbarShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSnackbar

/// The values used to display a snackbar in the documentation page.
@Observable
final class SnackbarShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var isInline: Bool = true
    var icon: Iconography? = .infoOutline
    var title: String = "Title"
    var message: String = "Snackbar placeholder"
    var isCustomContent: Bool = false
    var isButton: Bool = true
    var buttonTitle: String = "Tap"
    var intent: SnackbarIntent = .default
    var alignment: SnackbarAlignment = .default
    var direction: SnackbarDirection = .default
    var autoDismissDelay: SnackbarAutoDismissDelay?

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        isInline: Bool = true,
        isButton: Bool = true
    ) {
        self.init()
        self.isInline = isInline
        self.isButton = isButton
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? SnackbarShowcaseModel else {
            return
        }

        self.isInline = model.isInline
        self.icon = model.icon
        self.title = model.title
        self.message = model.message
        self.isCustomContent = model.isCustomContent
        self.isButton = model.isButton
        self.buttonTitle = model.buttonTitle
        self.intent = model.intent
        self.alignment = model.alignment
        self.direction = model.direction
        self.autoDismissDelay = model.autoDismissDelay
    }
}
