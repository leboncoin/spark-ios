//
//  ChipExtraContentViewModifier.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

private struct ChipExtraContentViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.chipIntent) private var intent
    @Environment(\.chipVariant) private var variant
    @Environment(\.isSelected) private var isSelected

    let isPressed: Bool

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .foregroundStyle(self.theme.colors.extraContent(
                intent: self.intent,
                variant: self.variant,
                isSelected: self.isSelected,
                isPressed: self.isPressed
            ))
            .dynamicTypeSize(...DynamicTypeSize.accessibility1)
    }
}

extension View {

    func chipExtraContent(isPressed: Bool) -> some View {
        self.modifier(ChipExtraContentViewModifier(isPressed: isPressed))
    }
}
