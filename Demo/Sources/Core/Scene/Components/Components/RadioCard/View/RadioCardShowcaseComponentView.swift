//
//  RadioCardShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark radio card group built from a ``RadioCardShowcaseModel``.
struct RadioCardShowcaseComponentView: View {

    // MARK: - Properties

    let model: RadioCardShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selection: Binding<Int> {
        Binding(
            get: { self.model.selection },
            set: { self.model.selection = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        SparkRadioCardGroup(selection: self.selection) {
            ForEach(self.model.tags, id: \.self) { tag in
                self.card(tag: tag)
                    .disabled(!self.model.isEnabled(tag: tag))
            }
        }
        .onChange(of: self.model.numberOfCards) { _, numberOfCards in
            // Remove the selection of the removed cards
            if self.model.selection >= numberOfCards { self.model.selection = 0 }
        }
        .sparkTheme(self.theme)
        .sparkRadioButtonIntent(self.model.intent)
        .sparkRadioCardOrientation(self.model.orientation)
        .sparkRadioCardIsRadioButtonHidden(self.model.isRadioButtonHidden)
        .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func card(tag: Int) -> some View {
        if self.model.isSlot {
            // Custom content (one slot)
            SparkRadioCard(tag: tag) {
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
            SparkRadioCard(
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
            SparkRadioCard(
                tag: tag,
                title: self.model.title(tag: tag),
                description: self.model.description(tag: tag)
            )
        }
    }
}
