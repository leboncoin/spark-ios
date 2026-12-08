//
//  CheckboxCardShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark checkbox card group built from a ``CheckboxCardShowcaseModel``.
struct CheckboxCardShowcaseComponentView: View {

    // MARK: - Properties

    let model: CheckboxCardShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selection: Binding<Set<Int>> {
        Binding(
            get: { self.model.selection },
            set: { self.model.selection = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        SparkCheckboxCardGroup(selection: self.selection) {
            ForEach(self.model.tags, id: \.self) { tag in
                self.card(tag: tag)
                    .disabled(!self.model.isEnabled(tag: tag))
            }
        }
        .onChange(of: self.model.numberOfCards) { _, numberOfCards in
            // Remove the selection of the removed cards
            self.model.selection = self.model.selection.filter { $0 < numberOfCards }
        }
        .sparkTheme(self.theme)
        .sparkCheckboxIntent(self.model.intent)
        .sparkCheckboxCardOrientation(self.model.orientation)
        .sparkCheckboxCardIsCheckboxHidden(self.model.isCheckboxHidden)
        .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func card(tag: Int) -> some View {
        if self.model.isSlot {
            // Custom content (one slot)
            SparkCheckboxCard(tag: tag) {
                HStack(spacing: 12) {
                    Image(systemName: self.model.icon(tag: tag))
                        .font(.title2)
                        .foregroundStyle(.secondary)
                        .accessibilityHidden(true)
                    Text(self.model.title(tag: tag))
                        .font(.headline)
                }
            }
        } else if self.model.isAddon {
            // Title, optional description, with addon
            SparkCheckboxCard(
                tag: tag,
                title: self.model.title(tag: tag),
                description: self.model.description(tag: tag)
            ) {
                Image(systemName: self.model.icon(tag: tag))
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
        } else {
            // Title, optional description, without addon
            SparkCheckboxCard(
                tag: tag,
                title: self.model.title(tag: tag),
                description: self.model.description(tag: tag)
            )
        }
    }
}
