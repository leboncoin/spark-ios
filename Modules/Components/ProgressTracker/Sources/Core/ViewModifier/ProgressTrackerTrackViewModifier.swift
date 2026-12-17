//
//  ProgressTrackerTrackViewModifier.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

private struct ProgressTrackerTrackViewModifier: ViewModifier {

    // MARK: - Properties

    let isVisible: Bool
    let isDimmed: Bool

    @Environment(\.theme) private var theme
    @Environment(\.progressTrackerOrientation) private var orientation
    @Environment(\.progressTrackerIsSeparatorHidden) private var isSeparatorHidden

    // MARK: - View

    func body(content: Content) -> some View {
        let size = self.theme.size
        let isHorizontal = self.orientation == .horizontal

        content
            .foregroundStyle(self.isDisplayed ? self.theme.colors.track : ColorTokenDefault.clear)
            .opacity(self.theme.opacity.value(isDimmed: self.isDimmed))
            .frame(
                width: isHorizontal ? nil : size.trackThickness,
                height: isHorizontal ? size.trackThickness : nil
            )
            .frame(
                minWidth: isHorizontal ? size.trackMinLength : nil,
                maxWidth: isHorizontal ? .infinity : nil,
                minHeight: isHorizontal ? nil : size.trackMinLength,
                maxHeight: isHorizontal ? nil : .infinity
            )
            .accessibilityHidden(true)
    }

    // MARK: - Getter

    private var isDisplayed: Bool {
        self.isVisible && !self.isSeparatorHidden
    }
}

extension View {

    func progressTrackerTrack(isVisible: Bool, isDimmed: Bool) -> some View {
        self.modifier(ProgressTrackerTrackViewModifier(isVisible: isVisible, isDimmed: isDimmed))
    }
}
