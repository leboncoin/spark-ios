//
//  TextLinkShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextLink

/// The values used to display a text link in the documentation page.
@Observable
final class TextLinkShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var text: String = "My TextLink"
    var icon: Iconography?
    var isHighlightRange: Bool = false
    var intent: TextLinkDemoIntent = .default
    var intentCustomColorToken: ColorTokens = .accent
    var variant: TextLinkVariant = .default
    var typography: TextLinkTypography = .default
    var alignment: TextLinkAlignment = .default
    var textAlignment: TextAlignment = .leading
    var numberOfLines: Int = 0

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        icon: Iconography? = nil,
        intent: TextLinkDemoIntent = .default
    ) {
        self.init()
        self.icon = icon
        self.intent = intent
    }

    // MARK: - Getter

    /// The displayed text (a long text when the highlight range is enabled).
    var displayedText: String {
        self.isHighlightRange ? TextLinkConfiguration.Constants.Long.text : self.text
    }

    /// The highlight range of the text.
    var highlightRange: NSRange? {
        self.isHighlightRange ? TextLinkConfiguration.Constants.Long.textHighlightRange : nil
    }

    /// The Spark intent of the text link.
    var sparkIntent: TextLinkIntent {
        return switch self.intent {
        case .accent: .accent
        case .alert: .alert
        case .danger: .danger
        case .info: .info
        case .main: .main
        case .neutral: .neutral
        case .success: .success
        case .support: .support
        case .custom: .custom(self.intentCustomColorToken.value)
        }
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? TextLinkShowcaseModel else {
            return
        }

        self.text = model.text
        self.icon = model.icon
        self.isHighlightRange = model.isHighlightRange
        self.intent = model.intent
        self.intentCustomColorToken = model.intentCustomColorToken
        self.variant = model.variant
        self.typography = model.typography
        self.alignment = model.alignment
        self.textAlignment = model.textAlignment
        self.numberOfLines = model.numberOfLines
    }
}
