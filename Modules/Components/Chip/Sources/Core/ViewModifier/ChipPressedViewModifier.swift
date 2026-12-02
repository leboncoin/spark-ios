//
//  ChipPressedViewModifier.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ChipPressedViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.chipIntent) private var intent
    @Environment(\.chipVariant) private var variant
    @Environment(\.isSelected) private var isSelected

    let isPressed: Bool

    // MARK: - View

    func body(content: Content) -> some View {
        let state = ChipAnimationState(
            isPressed: self.isPressed,
            isSelected: self.isSelected,
            intent: self.intent,
            variant: self.variant
        )

        content
            .scaleEffect(self.theme.scaleEffect.value(isPressed: self.isPressed))
            .optionalAnimation(.easeInOut(duration: self.theme.animation.pressedDuration), value: state)
    }
}

// MARK: - State

private struct ChipAnimationState: Equatable {

    // MARK: - Properties

    let isPressed: Bool
    let isSelected: Bool
    let intent: ChipIntent
    let variant: ChipVariant
}

extension View {

    func chipPressed(isPressed: Bool) -> some View {
        self.modifier(ChipPressedViewModifier(isPressed: isPressed))
    }
}
