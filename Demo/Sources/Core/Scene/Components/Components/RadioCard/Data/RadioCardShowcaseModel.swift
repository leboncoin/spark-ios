//
//  RadioCardShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a radio card group in the documentation page.
@Observable
final class RadioCardShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: RadioButtonIntent = .default
    var orientation: SelectionCardOrientation = .default
    var isRadioButtonHidden: Bool = false
    var numberOfCards: Int = 3
    var selection: Int = 0
    var isDescription: Bool = true
    var isAddon: Bool = false
    var isSlot: Bool = false
    var isLastCardDisabled: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        isDescription: Bool = true
    ) {
        self.init()
        self.isDescription = isDescription
    }

    // MARK: - Getter

    /// The tags of the cards.
    var tags: [Int] {
        Array(0..<max(1, self.numberOfCards))
    }

    /// The title of a card.
    func title(tag: Int) -> String {
        Self.titles[tag % Self.titles.count]
    }

    /// The optional description of a card.
    func description(tag: Int) -> String? {
        self.isDescription ? Self.descriptions[tag % Self.descriptions.count] : nil
    }

    /// The SF Symbol of the addon of a card.
    func icon(tag: Int) -> String {
        Self.icons[tag % Self.icons.count]
    }

    /// Indicates if the card is enabled.
    func isEnabled(tag: Int) -> Bool {
        !(self.isLastCardDisabled && tag == self.numberOfCards - 1)
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? RadioCardShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.orientation = model.orientation
        self.isRadioButtonHidden = model.isRadioButtonHidden
        self.numberOfCards = model.numberOfCards
        self.selection = model.selection
        self.isDescription = model.isDescription
        self.isAddon = model.isAddon
        self.isSlot = model.isSlot
        self.isLastCardDisabled = model.isLastCardDisabled
    }
}

// MARK: - Content

private extension RadioCardShowcaseModel {

    static let titles = ["Carte bancaire", "Virement bancaire", "Portefeuille numérique", "Paiement en 3 fois"]
    static let descriptions = [
        "Payez en toute sécurité avec votre carte de débit ou de crédit préférée.",
        "Payez par virement depuis votre compte bancaire.",
        "Payez avec votre portefeuille numérique.",
        "Payez en trois fois sans frais."
    ]
    static let icons = ["creditcard", "building.columns", "wallet.pass", "calendar"]
}
