//
//  ProgressTrackerLabelViewModifier.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressTrackerLabelViewModifier: ViewModifier {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.progressTrackerStep) private var step
    @Environment(\.progressTrackerOrientation) private var orientation

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .font(self.theme.typography.label(isSelected: self.step.isSelected))
            .foregroundStyle(self.theme.colors.label(
                isEnabled: self.step.isEnabled,
                isUpcoming: self.step.status == .upcoming
            ))
            .multilineTextAlignment(self.textAlignment)
    }

    // MARK: - Getter

    private var textAlignment: TextAlignment {
        return switch self.orientation {
        case .horizontal: .center
        case .vertical: .leading
        }
    }
}

extension View {

    func progressTrackerLabel() -> some View {
        self.modifier(ProgressTrackerLabelViewModifier())
    }
}
