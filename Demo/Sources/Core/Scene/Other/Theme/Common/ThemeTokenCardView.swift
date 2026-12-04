//
//  ThemeTokenCardView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A selectable rounded card used by the theme lists.
struct ThemeTokenCardView<Content: View>: View {

    // MARK: - Properties

    let isSelected: Bool
    @ViewBuilder let content: () -> Content
    let action: () -> Void

    // MARK: - View

    var body: some View {
        self.content()
            .padding(Spacing.medium.rawValue)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .fill(Color.secondary.opacity(0.12))
            }
            .overlay {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .strokeBorder(
                        self.isSelected ? Color.accentColor : Color.secondary.opacity(0.25),
                        lineWidth: self.isSelected ? 2 : 1
                    )
            }
            .contentShape(Rectangle())
            .onTapGesture(perform: self.action)
            .accessibilityAddTraits(self.isSelected ? [.isButton, .isSelected] : .isButton)
    }
}
