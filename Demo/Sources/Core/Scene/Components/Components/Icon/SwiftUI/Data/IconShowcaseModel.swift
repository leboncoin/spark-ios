//
//  IconShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentIcon

/// The values used to display an icon in the documentation page.
@Observable
final class IconShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var icon: Iconography = .heartFill
    var intent: IconDemoIntent = .default
    var intentCustomColorToken: ColorTokens = .accent
    var size: IconDemoSize = .default
    var sizeCustomValue: Int = 40

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        intent: IconDemoIntent = .default,
        size: IconDemoSize = .default
    ) {
        self.init()
        self.intent = intent
        self.size = size
    }

    // MARK: - Getter

    /// The Spark intent of the icon.
    var sparkIntent: IconIntent {
        return switch self.intent {
        case .ai: .ai
        case .accent: .accent
        case .alert: .alert
        case .error: .error
        case .info: .info
        case .main: .main
        case .neutral: .neutral
        case .success: .success
        case .support: .support
        case .custom: .custom(self.intentCustomColorToken.value)
        }
    }

    /// The Spark size of the icon.
    var sparkSize: IconSize {
        return switch self.size {
        case .small: .small
        case .medium: .medium
        case .large: .large
        case .extraLarge: .extraLarge
        case .custom: .custom(CGFloat(self.sizeCustomValue))
        }
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? IconShowcaseModel else {
            return
        }

        self.icon = model.icon
        self.intent = model.intent
        self.intentCustomColorToken = model.intentCustomColorToken
        self.size = model.size
        self.sizeCustomValue = model.sizeCustomValue
    }
}
