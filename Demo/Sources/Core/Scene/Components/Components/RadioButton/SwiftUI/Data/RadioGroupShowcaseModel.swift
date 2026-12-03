//
//  RadioGroupShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a radio group in the documentation page.
@Observable
final class RadioGroupShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: RadioButtonIntent = .default
    var axis: RadioGroupAxis = .default
    var isAnimated: Bool = true
    var numberOfItems: Int = 3
    var selectedID: Int? = 1
    var isCustomContent: Bool = false
    var isLongText: Bool = false
    var isLastItemDisabled: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        numberOfItems: Int = 3
    ) {
        self.init()
        self.numberOfItems = numberOfItems
    }

    // MARK: - Getter

    /// The ids of the items.
    var itemIDs: [Int] {
        Array(1...max(1, self.numberOfItems))
    }

    /// The title of an item.
    func text(id: Int) -> String {
        return if self.isLongText {
            "Quisque viverra tincidunt diam sed eleifend. Phasellus malesuada vitae dui a pharetra."
        } else {
            "My item \(id)"
        }
    }

    /// Indicates if the item is enabled.
    func isEnabled(id: Int) -> Bool {
        !(self.isLastItemDisabled && id == self.numberOfItems)
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? RadioGroupShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.axis = model.axis
        self.isAnimated = model.isAnimated
        self.numberOfItems = model.numberOfItems
        self.selectedID = model.selectedID
        self.isCustomContent = model.isCustomContent
        self.isLongText = model.isLongText
        self.isLastItemDisabled = model.isLastItemDisabled
    }
}
