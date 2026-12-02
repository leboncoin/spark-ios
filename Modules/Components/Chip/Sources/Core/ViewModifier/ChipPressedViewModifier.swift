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
    @Environment(\.isSelected) private var isSelected

    let isPressed: Bool

    // MARK: - View

    func body(content: Content) -> some View {
        let animation: Animation = .easeInOut(duration: self.theme.animation.pressedDuration)

        content
            .scaleEffect(self.theme.scaleEffect.value(isPressed: self.isPressed))
            .optionalAnimation(animation, value: self.isPressed)
            .optionalAnimation(animation, value: self.isSelected)
    }
}

extension View {

    func chipPressed(isPressed: Bool) -> some View {
        self.modifier(ChipPressedViewModifier(isPressed: isPressed))
    }
}
