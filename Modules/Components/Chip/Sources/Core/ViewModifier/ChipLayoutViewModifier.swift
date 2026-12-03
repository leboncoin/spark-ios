//
//  ChipLayoutViewModifier.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ChipLayoutViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.chipSize) private var size

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .sparkPadding(.horizontal, self.theme.layout.horizontalPadding)
            .sparkFrame(height: self.theme.size.height(for: self.size))
    }
}

extension View {

    func chipLayout() -> some View {
        self.modifier(ChipLayoutViewModifier())
    }
}
