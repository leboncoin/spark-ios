//
//  ChipBackgroundViewModifier.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

private struct ChipBackgroundViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.chipIntent) private var intent
    @Environment(\.chipVariant) private var variant
    @Environment(\.isSelected) private var isSelected

    let isPressed: Bool

    // MARK: - View

    func body(content: Content) -> some View {
        let colors = self.theme.colors
        let border = self.theme.border

        content
            .background(colors.background(
                intent: self.intent,
                variant: self.variant,
                isSelected: self.isSelected,
                isPressed: self.isPressed
            ))
            .sparkBorder(
                width: border.width,
                radius: border.radius,
                dash: border.dash(variant: self.variant),
                colorToken: colors.border(
                    intent: self.intent,
                    variant: self.variant,
                    isSelected: self.isSelected,
                    isPressed: self.isPressed
                )
            )
    }
}

extension View {

    func chipBackground(isPressed: Bool) -> some View {
        self.modifier(ChipBackgroundViewModifier(isPressed: isPressed))
    }
}
