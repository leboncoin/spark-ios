//
//  BadgeShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 26/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentBadge

/// The Spark badge built from a ``BadgeShowcaseModel``.
struct BadgeShowcaseComponentView: View {

    // MARK: - Properties

    let model: BadgeShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    // MARK: - View

    var body: some View {
        self.content()
            .sparkTheme(self.theme)
            .sparkBadgeIntent(self.model.intent)
            .sparkBadgeSize(self.model.size)
            .sparkBadgeIsBorder(self.model.isBorder)
    }

    @ViewBuilder
    private func content() -> some View {
        if self.model.isAttached {
            // Attached on another view
            RoundedRectangle(cornerRadius: 8)
                .fill(.gray.opacity(0.3))
                .frame(width: 48, height: 48)
                .attachSparkBadge(position: self.model.position) {
                    self.badge()
                }
        } else {
            // Alone
            self.badge()
        }
    }

    // MARK: - Badge

    @ViewBuilder
    private func badge() -> some View {
        switch (self.model.isValue, self.model.unit.isEmpty) {
        // Without value
        case (false, _):
            SparkBadge()

        // With value, without unit
        case (true, true):
            SparkBadge(value: self.model.value)

        // With value and unit
        case (true, false):
            SparkBadge(
                value: self.model.value,
                unit: self.model.unit
            )
        }
    }
}
