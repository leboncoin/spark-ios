//
//  ProgressBarTrackViewModifier.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressBarTrackViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.progressBarShape) private var shape

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .background(self.theme.colors.track)
            .clipShape(RoundedRectangle(cornerRadius: self.theme.border.radius(shape: self.shape)))
    }
}

extension View {

    func progressBarTrack() -> some View {
        self.modifier(ProgressBarTrackViewModifier())
    }
}
