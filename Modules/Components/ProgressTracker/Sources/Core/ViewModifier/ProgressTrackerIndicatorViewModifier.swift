//
//  ProgressTrackerIndicatorViewModifier.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

private struct ProgressTrackerIndicatorViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.progressTrackerIntent) private var intent
    @Environment(\.progressTrackerVariant) private var variant
    @Environment(\.progressTrackerIndicatorSize) private var size
    @Environment(\.progressTrackerStep) private var step

    // MARK: - View

    func body(content: Content) -> some View {
        let colors = self.theme.colors
        let border = self.theme.border
        let indicatorSize = self.theme.size.indicator(self.size)

        content
            .font(self.theme.typography.indicator)
            .foregroundStyle(colors.indicatorContent(
                intent: self.intent,
                variant: self.variant,
                isSelected: self.step.isSelected,
                isPressed: self.step.isPressed
            ))
            .sparkFrame(width: indicatorSize, height: indicatorSize)
            .background(colors.indicatorBackground(
                intent: self.intent,
                variant: self.variant,
                isSelected: self.step.isSelected,
                isPressed: self.step.isPressed
            ))
            .sparkBorder(
                width: border.width,
                radius: border.radius,
                colorToken: colors.indicatorBorder(
                    intent: self.intent,
                    variant: self.variant,
                    isSelected: self.step.isSelected,
                    isPressed: self.step.isPressed
                )
            )
            .opacity(self.theme.opacity.value(isDimmed: self.step.isDimmed))
    }
}

extension View {

    func progressTrackerIndicator() -> some View {
        self.modifier(ProgressTrackerIndicatorViewModifier())
    }
}
