//
//  ProgressTrackerIndicatorIconViewModifier.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressTrackerIndicatorIconViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .sparkFrame(
                width: self.theme.size.icon,
                height: self.theme.size.icon
            )
            .accessibilityHidden(true)
    }
}

extension View {

    func progressTrackerIndicatorIcon() -> some View {
        self.modifier(ProgressTrackerIndicatorIconViewModifier())
    }
}
