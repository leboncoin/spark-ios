//
//  SpinnerShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSpinner

/// The Spark spinner built from a ``SpinnerShowcaseModel``.
struct SpinnerShowcaseComponentView: View {

    // MARK: - Properties

    let model: SpinnerShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        SparkSpinner()
            .sparkTheme(self.theme)
            .sparkSpinnerIntent(self.intent())
            .sparkSpinnerSize(self.model.size)
    }

    // MARK: - Getter

    private func intent() -> SpinnerIntent {
        return switch self.model.intent {
        case .accent: .accent
        case .alert: .alert
        case .error: .error
        case .info: .info
        case .main: .main
        case .neutral: .neutral
        case .success: .success
        case .support: .support
        case .custom: .custom(self.model.intentCustomColorToken.value)
        }
    }
}
