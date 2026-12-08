//
//  TabShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTab
@_spi(SI_SPI) import SparkComponentBadge

/// The Spark tab built from a ``TabShowcaseModel``.
struct TabShowcaseComponentView: View {

    // MARK: - Properties

    let model: TabShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selection: Binding<Int> {
        Binding(
            get: { self.model.selection },
            set: { self.model.selection = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        SparkTab(selection: self.selection) {
            ForEach(1...max(self.model.numberOfItems, 2), id: \.self) { index in
                self.item(at: index)
            }
        }
        .onChange(of: self.model.numberOfItems) { _, numberOfItems in
            // Reset the selection if the selected item was removed
            if self.model.selection > max(numberOfItems, 2) { self.model.selection = 1 }
        }
        .sparkTheme(self.theme)
        .sparkTabIntent(self.model.intent)
        .sparkTabSize(self.model.size)
        .sparkTabApportionsSegmentWidthsByContent(self.model.apportionsSegmentWidthsByContent)
        .disabled(!self.model.isEnabled.value)
    }

    // MARK: - Item

    @ViewBuilder
    private func item(at index: Int) -> some View {
        let text = "Item \(index)"
        let icon = Image(systemName: .tabRandomSystemImage(at: index - 1))

        switch (self.model.contentType, self.model.isExtraLabel) {
        // Text, without extra label
        case (.text, false):
            SparkTabItem(tag: index, text: text)

        // Text, with extra label
        case (.text, true):
            SparkTabItem(tag: index, text: text) {
                self.badge(at: index)
            }

        // Text and icon, without extra label
        case (.textAndIcon, false):
            SparkTabItem(tag: index, text: text, icon: icon)

        // Text and icon, with extra label
        case (.textAndIcon, true):
            SparkTabItem(tag: index, text: text, icon: icon) {
                self.badge(at: index)
            }

        // Icon, without extra label
        case (.icon, false):
            SparkTabItem(tag: index, icon: icon)

        // Icon, with extra label (displayed as the label, next to the icon)
        case (.icon, true):
            SparkTabItem(tag: index, icon: icon) {
                self.badge(at: index)
            }
        }
    }

    // MARK: - Badge

    private func badge(at index: Int) -> some View {
        SparkBadge(value: index * 3)
            .sparkTheme(self.theme)
            .sparkBadgeIntent(.support)
            .sparkBadgeSize(self.model.size.demoBadgeSize)
            .sparkBadgeIsBorder(false)
    }
}
