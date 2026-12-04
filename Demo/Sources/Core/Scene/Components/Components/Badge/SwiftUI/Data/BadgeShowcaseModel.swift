//
//  BadgeShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 26/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentBadge

/// The values used to display a badge in the documentation page.
@Observable
final class BadgeShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: BadgeIntent = .default
    var size: BadgeSize = .default
    var isValue: Bool = true
    var value: Int = 8
    var unit: String = ""
    var isBorder: Bool = true
    var isAttached: Bool = false
    var position: BadgePosition = .topTrailingCorner

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        isValue: Bool = true,
        isAttached: Bool = false
    ) {
        self.init()
        self.isValue = isValue
        self.isAttached = isAttached
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? BadgeShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.size = model.size
        self.isValue = model.isValue
        self.value = model.value
        self.unit = model.unit
        self.isBorder = model.isBorder
        self.isAttached = model.isAttached
        self.position = model.position
    }
}
