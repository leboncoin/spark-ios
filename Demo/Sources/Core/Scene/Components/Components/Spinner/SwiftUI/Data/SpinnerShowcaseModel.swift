//
//  SpinnerShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSpinner

/// The values used to display a spinner in the documentation page.
@Observable
final class SpinnerShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: SpinnerDemoIntent = .default
    var intentCustomColorToken: ColorTokens = .main
    var size: SpinnerSize = .default

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        intent: SpinnerDemoIntent = .default
    ) {
        self.init()
        self.intent = intent
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? SpinnerShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.intentCustomColorToken = model.intentCustomColorToken
        self.size = model.size
    }
}
