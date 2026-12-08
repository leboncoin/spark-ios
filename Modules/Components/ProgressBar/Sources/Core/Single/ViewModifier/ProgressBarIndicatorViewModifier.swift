//
//  ProgressBarIndicatorViewModifier.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressBarIndicatorViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.progressBarIntent) private var intent
    @Environment(\.progressBarShape) private var shape

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .background(self.theme.colors.indicator(intent: self.intent))
            .clipShape(RoundedRectangle(cornerRadius: self.theme.border.radius(shape: self.shape)))
            .progressBarHeight()
    }
}

extension View {

    func progressBarIndicator() -> some View {
        self.modifier(ProgressBarIndicatorViewModifier())
    }
}
