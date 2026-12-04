//
//  ColorItemView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

/// The color preview (displayed in the card and in the details):
/// one swatch split in the four appearances, with their labels below.
struct ColorItemView: View {

    // MARK: - Properties

    @Environment(\.isThemeTokenDetail) private var isDetail

    let viewModel: ColorItemViewModel

    // MARK: - View

    var body: some View {
        if self.isDetail {
            self.detailView
        } else {
            self.cardView
        }
    }

    // MARK: - Detail View

    /// One line per appearance: the swatch and the name (the hex values are in the infos).
    private var detailView: some View {
        VStack(spacing: Spacing.small.rawValue) {
            ForEach(ColorAppearance.allCases) { appearance in
                HStack(spacing: Spacing.medium.rawValue) {
                    appearance.resolve(self.viewModel.color)
                        .frame(width: 64, height: 40)
                        .background(CheckerboardView())
                        .clipShape(RoundedRectangle(cornerRadius: Radius.small.rawValue))
                        .overlay {
                            RoundedRectangle(cornerRadius: Radius.small.rawValue)
                                .strokeBorder(Color.secondary.opacity(0.3), lineWidth: 1)
                        }

                    Label(appearance.title, systemImage: appearance.icon)
                        .foregroundStyle(.primary)

                    Spacer()
                }
            }
        }
    }

    // MARK: - Card View

    private var cardView: some View {
        VStack(spacing: Spacing.small.rawValue) {
            HStack(spacing: .zero) {
                ForEach(ColorAppearance.allCases) { appearance in
                    appearance.resolve(self.viewModel.color)
                }
            }
            .frame(height: 48)
            .background(CheckerboardView())
            .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
            .overlay {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .strokeBorder(Color.secondary.opacity(0.3), lineWidth: 1)
            }

            HStack(spacing: .zero) {
                ForEach(ColorAppearance.allCases) { appearance in
                    Label(appearance.title, systemImage: appearance.icon)
                        .labelStyle(.titleAndIcon)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .frame(maxWidth: .infinity)
                }
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(self.viewModel.name)
    }
}

// MARK: - Subview

/// Displayed behind the swatch to show the transparency.
private struct CheckerboardView: View {

    // MARK: - View

    var body: some View {
        Canvas { context, size in
            let square: CGFloat = 6
            for row in 0..<Int(ceil(size.height / square)) {
                for column in 0..<Int(ceil(size.width / square)) where (row + column).isMultiple(of: 2) {
                    let rect = CGRect(x: CGFloat(column) * square, y: CGFloat(row) * square, width: square, height: square)
                    context.fill(Path(rect), with: .color(.gray.opacity(0.25)))
                }
            }
        }
    }
}
