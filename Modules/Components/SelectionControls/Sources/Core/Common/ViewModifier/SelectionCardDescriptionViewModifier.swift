//
//  SelectionCardDescriptionViewModifier.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct SelectionCardDescriptionViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .font(self.theme.selectionCardTypography.description)
            .foregroundStyle(self.theme.selectionCardColors.description)
    }
}

extension View {

    func selectionCardDescription() -> some View {
        self.modifier(SelectionCardDescriptionViewModifier())
    }
}
