//
//  AwarenessCardShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The values used to display an awareness card in the documentation page.
@Observable
final class AwarenessCardShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: CardIntent = .default
    var icon: Iconography? = .infoOutline
    var contentType: AwarenessCardContentType = .all
    var isCustomContent: Bool = false
    var title: String = "Awareness Card"
    var titleSecondText: String = "is amazing"
    var description: String = "This is an awareness card to inform users about important information."
    var descriptionSecondText: String = "is amazing"
    var action: AwarenessCardActionType? = .textLink

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        contentType: AwarenessCardContentType = .all,
        isCustomContent: Bool = false,
        action: AwarenessCardActionType? = .textLink
    ) {
        self.init()
        self.contentType = contentType
        self.isCustomContent = isCustomContent
        self.action = action
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? AwarenessCardShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.icon = model.icon
        self.contentType = model.contentType
        self.isCustomContent = model.isCustomContent
        self.title = model.title
        self.titleSecondText = model.titleSecondText
        self.description = model.description
        self.descriptionSecondText = model.descriptionSecondText
        self.action = model.action
    }
}
