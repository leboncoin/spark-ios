//
//  ChipShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentChip
@_spi(SI_SPI) import SparkComponentBadge

/// The Spark chip built from a ``ChipShowcaseModel``.
struct ChipShowcaseComponentView: View {

    // MARK: - Properties

    let model: ChipShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.chip()
            .sparkTheme(self.theme)
            .sparkChipIntent(self.model.intent)
            .sparkChipVariant(self.model.variant)
            .sparkChipAlignment(self.model.alignment)
            .sparkChipSize(self.model.size)
            .sparkIsSelected(self.model.isSelected)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("Chip"), showAlert: self.$isAlertPresented)
    }

    // MARK: - Chip

    @ViewBuilder
    private func chip() -> some View {
        let icon = Image(icon: self.model.icon)
        let action: (() -> Void)? = self.model.isAction ? { self.isAlertPresented = true } : nil

        switch (self.model.isCustomLabel, icon, self.model.text.isEmpty, self.model.isExtraContent) {
        // Custom label, without extra content
        case (true, _, _, false):
            SparkChip(
                icon: icon,
                action: action,
                label: { self.customLabel() }
            )

        // Custom label, with extra content
        case (true, _, _, true):
            SparkChip(
                icon: icon,
                action: action,
                label: { self.customLabel() },
                extraContent: { self.extraContent() }
            )

        // Icon only, without extra content
        case (false, .some(let icon), true, false):
            SparkChip(
                icon: icon,
                action: action
            )

        // Icon only, with extra content
        case (false, .some(let icon), true, true):
            SparkChip(
                icon: icon,
                action: action,
                extraContent: { self.extraContent() }
            )

        // Text (and optional icon), without extra content
        case (false, _, _, false):
            SparkChip(
                self.model.text,
                icon: icon,
                action: action
            )

        // Text (and optional icon), with extra content
        case (false, _, _, true):
            SparkChip(
                self.model.text,
                icon: icon,
                action: action,
                extraContent: { self.extraContent() }
            )
        }
    }

    // MARK: - Subviews

    private func customLabel() -> some View {
        HStack {
            Text(self.model.text)
                .foregroundStyle(.orange)
            Text("is amazing")
                .font(.footnote)
                .foregroundStyle(.blue)
        }
    }

    private func extraContent() -> some View {
        SparkBadge(value: self.model.badgeValue)
            .sparkBadgeSize(.small)
    }
}
