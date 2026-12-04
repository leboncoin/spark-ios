//
//  CardShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The values used to display a card in the documentation page.
@Observable
final class CardShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: CardIntent = .default
    var variant: CardVariant = .default
    var isHighlighted: Bool = false
    var padding: CardPadding = .default
    var isAction: Bool = false
    var headerType: CardShowcaseHeaderType?
    var header: String = "New !"
    var headerPosition: CardHeaderPosition = .default

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        headerType: CardShowcaseHeaderType? = nil,
        isAction: Bool = false
    ) {
        self.init()
        self.headerType = headerType
        self.isAction = isAction
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? CardShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.variant = model.variant
        self.isHighlighted = model.isHighlighted
        self.padding = model.padding
        self.isAction = model.isAction
        self.headerType = model.headerType
        self.header = model.header
        self.headerPosition = model.headerPosition
    }
}

// MARK: - Header Type

/// The type of the header of the card in the documentation page.
enum CardShowcaseHeaderType: String, CaseIterable {
    case text
    case custom
}
