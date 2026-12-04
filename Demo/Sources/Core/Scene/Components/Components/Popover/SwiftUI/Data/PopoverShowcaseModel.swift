//
//  PopoverShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentPopover

/// The values used to display a popover in the documentation page.
@Observable
final class PopoverShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: PopoverIntent = .info
    var text: String = "This is the popover text"
    var arrowEdge: Edge = .top

    // MARK: - Initialization

    required init() {
        super.init()
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? PopoverShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.text = model.text
        self.arrowEdge = model.arrowEdge
    }
}
