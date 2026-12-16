//
//  FormFieldHelperImageViewModifier.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct FormFieldHelperImageViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.formFieldState) private var state

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .foregroundStyle(self.theme.colors.helper(state: self.state).color)
            .opacity(self.theme.opacity.text(isEnabled: self.isEnabled))
            .sparkFrame(size: self.theme.size.icon)
    }
}

extension View {

    func formFieldHelperImage() -> some View {
        self.modifier(FormFieldHelperImageViewModifier())
    }
}
