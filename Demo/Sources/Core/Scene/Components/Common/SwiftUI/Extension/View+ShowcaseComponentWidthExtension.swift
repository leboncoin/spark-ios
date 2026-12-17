//
//  View+ShowcaseComponentWidthExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

// MARK: - Extension

extension View {

    // MARK: - Methods

    /// Limits the width of the documented component to the width of the biggest iPhone (iPhone Pro Max: 440 pt).
    /// The limit is also applied when the proposed width is unspecified (ex: in a horizontal ScrollView),
    /// so the texts wrap instead of growing indefinitely.
    /// - Parameter maxWidth: The maximum width. Use ``showcaseScrollComponentMaxWidth`` in a horizontal ScrollView.
    func showcaseComponentMaxWidth(_ maxWidth: CGFloat = 440) -> some View {
        let layout = ShowcaseMaxWidthLayout(maxWidth: maxWidth)
        return layout {
            self
        }
    }
}

// MARK: - Constants

extension CGFloat {

    /// The maximum width of a component displayed in a horizontal ScrollView, so it stays fully visible on an iPhone.
    static let showcaseScrollComponentMaxWidth: CGFloat = 280
}

// MARK: - Layout

private struct ShowcaseMaxWidthLayout: SwiftUI.Layout {

    // MARK: - Properties

    let maxWidth: CGFloat

    // MARK: - Layout

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        subviews.first?.sizeThatFits(self.childProposal(proposal)) ?? .zero
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.first?.place(
            at: bounds.origin,
            proposal: self.childProposal(.init(width: bounds.width, height: bounds.height))
        )
    }

    // MARK: - Private Methods

    private func childProposal(_ proposal: ProposedViewSize) -> ProposedViewSize {
        .init(
            width: min(proposal.width ?? self.maxWidth, self.maxWidth),
            height: proposal.height
        )
    }
}
