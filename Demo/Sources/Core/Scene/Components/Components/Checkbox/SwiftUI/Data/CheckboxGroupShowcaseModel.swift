//
//  CheckboxGroupShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The values used to display a checkbox group in the documentation page.
@Observable
final class CheckboxGroupShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: CheckboxIntent = .default
    var axis: CheckboxGroupAxis = .default
    var numberOfItems: Int = 3
    var selectedIDs: [Int] = [1]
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

        guard let model = model as? CheckboxGroupShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.axis = model.axis
        self.numberOfItems = model.numberOfItems
        self.selectedIDs = model.selectedIDs
        self.isCustomContent = model.isCustomContent
        self.isLongText = model.isLongText
        self.isLastItemDisabled = model.isLastItemDisabled
    }
}
