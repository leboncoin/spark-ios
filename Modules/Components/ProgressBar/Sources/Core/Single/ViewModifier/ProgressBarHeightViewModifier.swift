//
//  ProgressBarHeightViewModifier.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressBarHeightViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    // MARK: - View

    func body(content: Content) -> some View {
        content.sparkFrame(height: self.theme.size.height)
    }
}

extension View {

    func progressBarHeight() -> some View {
        self.modifier(ProgressBarHeightViewModifier())
    }
}
