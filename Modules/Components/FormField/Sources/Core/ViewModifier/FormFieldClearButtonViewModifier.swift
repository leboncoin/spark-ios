//
//  FormFieldClearButtonViewModifier.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct FormFieldClearButtonViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .font(self.theme.typography.clearButton.font)
            .foregroundStyle(self.theme.colors.clearButton.color)
            .opacity(self.theme.opacity.text(isEnabled: self.isEnabled))
    }
}

extension View {

    func formFieldClearButton() -> some View {
        self.modifier(FormFieldClearButtonViewModifier())
    }
}
