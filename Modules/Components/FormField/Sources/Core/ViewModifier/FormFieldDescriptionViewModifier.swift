//
//  FormFieldDescriptionViewModifier.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct FormFieldDescriptionViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .font(self.theme.typography.description.font)
            .foregroundStyle(self.theme.colors.description.color)
            .opacity(self.theme.opacity.text(isEnabled: self.isEnabled))
    }
}

extension View {

    func formFieldDescription() -> some View {
        self.modifier(FormFieldDescriptionViewModifier())
    }
}
