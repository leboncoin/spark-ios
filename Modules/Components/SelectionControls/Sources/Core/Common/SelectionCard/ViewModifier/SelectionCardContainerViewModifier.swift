//
//  SelectionCardContainerViewModifier.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct SelectionCardContainerViewModifier: ViewModifier {

    // MARK: - Properties

    let intent: SelectionControlsIntent
    let isSelected: Bool
    let isPressed: Bool

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .sparkPadding(self.theme.selectionCardLayout.padding)
            .background(self.theme.selectionCardColors.containerBackground(isPressed: self.isPressed))
            .sparkBorder(
                width: self.theme.selectionCardBorder.containerWidth(isSelected: self.isSelected),
                radius: self.theme.selectionCardBorder.containerRadius,
                colorToken: self.theme.selectionCardColors.containerBorder(
                    intent: self.intent,
                    isSelected: self.isSelected
                )
            )
            .compositingGroup()
            .opacity(self.theme.selectionCardOpacity.value(isEnabled: self.isEnabled))
            .scaleEffect(self.theme.selectionCardScaleEffect.value(isPressed: self.isPressed))
            .optionalAnimation(self.theme.selectionCardAnimation.selection, value: self.isPressed)
            .optionalAnimation(self.theme.selectionCardAnimation.selection, value: self.isSelected)
    }
}

extension View {

    func selectionCardContainer(
        intent: SelectionControlsIntent,
        isSelected: Bool,
        isPressed: Bool
    ) -> some View {
        self.modifier(SelectionCardContainerViewModifier(
            intent: intent,
            isSelected: isSelected,
            isPressed: isPressed
        ))
    }
}
