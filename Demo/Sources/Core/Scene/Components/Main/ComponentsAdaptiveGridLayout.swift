//
//  ComponentsAdaptiveGridLayout.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 08/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A non-lazy adaptive grid.
/// Unlike the LazyVGrid, all the cells are measured at once,
/// so the content height of the scroll view stays stable
/// (the LazyVGrid estimates the unrealized rows on macOS,
/// which makes the scroll jump when it reaches the bottom).
struct ComponentsAdaptiveGridLayout: SwiftUI.Layout {

    // MARK: - Properties

    let minimum: CGFloat
    let maximum: CGFloat
    let spacing: CGFloat

    // MARK: - Layout

    func sizeThatFits(proposal: ProposedViewSize, subviews: LayoutSubviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? self.maximum
        let metrics = self.metrics(width: width, subviews: subviews)
        return CGSize(width: width, height: metrics.height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: LayoutSubviews, cache: inout ()) {
        let metrics = self.metrics(width: bounds.width, subviews: subviews)
        var y = bounds.minY
        for (rowIndex, rowHeight) in metrics.rowHeights.enumerated() {
            for column in 0..<metrics.columns {
                let index = rowIndex * metrics.columns + column
                guard index < subviews.count else { break }
                let x = bounds.minX + CGFloat(column) * (metrics.itemWidth + self.spacing)
                subviews[index].place(
                    at: CGPoint(x: x, y: y),
                    anchor: .topLeading,
                    proposal: ProposedViewSize(width: metrics.itemWidth, height: nil)
                )
            }
            y += rowHeight + self.spacing
        }
    }

    // MARK: - Methods

    private func metrics(width: CGFloat, subviews: LayoutSubviews) -> (columns: Int, itemWidth: CGFloat, rowHeights: [CGFloat], height: CGFloat) {
        let columns = max(1, Int((width + self.spacing) / (self.minimum + self.spacing)))
        let available = (width - CGFloat(columns - 1) * self.spacing) / CGFloat(columns)
        let itemWidth = min(self.maximum, max(0, available))
        let itemProposal = ProposedViewSize(width: itemWidth, height: nil)

        var rowHeights: [CGFloat] = []
        for start in stride(from: 0, to: subviews.count, by: columns) {
            let end = min(start + columns, subviews.count)
            let height = (start..<end)
                .map { subviews[$0].sizeThatFits(itemProposal).height }
                .max() ?? 0
            rowHeights.append(height)
        }

        let height = rowHeights.reduce(0, +) + CGFloat(max(0, rowHeights.count - 1)) * self.spacing
        return (columns, itemWidth, rowHeights, height)
    }
}
