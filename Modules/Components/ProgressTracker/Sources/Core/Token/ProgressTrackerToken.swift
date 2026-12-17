//
//  ProgressTrackerToken.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

/// Contains all token values for the ProgressTracker component, grouped like the ``Theme``.
///
/// - ``ProgressTrackerToken/Border``: the border width and radius of the indicator.
/// - ``ProgressTrackerToken/Colors``: the colors of the indicator, the label and the track.
/// - ``ProgressTrackerToken/Layout``: the spacings between the indicator, the track and the label.
/// - ``ProgressTrackerToken/Opacity``: the opacity of the dimmed indicator and track.
/// - ``ProgressTrackerToken/Size``: the theme-independent sizes (indicator, icon, track).
/// - ``ProgressTrackerToken/Typography``: the fonts of the indicator and the label.
///
/// - Tip: The token is available with `theme.component.progressTracker`.
/// Each category can also be used individually, e.g. `theme.component.progressTracker.colors`.
///
/// ## Creating a Custom ProgressTracker
///
/// ```swift
/// struct MyIndicator: View {
///     let theme: any Theme
///     let isSelected: Bool
///
///     var body: some View {
///         let token = self.theme.component.progressTracker
///
///         Text("1")
///             .font(token.typography.indicator.font)
///             .foregroundStyle(token.colors.indicatorContent(
///                 intent: .support,
///                 variant: .tinted,
///                 isSelected: self.isSelected,
///                 isPressed: false
///             ).color)
///             .frame(width: token.size.indicator(.large), height: token.size.indicator(.large))
///             .background(token.colors.indicatorBackground(
///                 intent: .support,
///                 variant: .tinted,
///                 isSelected: self.isSelected,
///                 isPressed: false
///             ).color)
///             .clipShape(Circle())
///     }
/// }
/// ```
public struct ProgressTrackerToken: Equatable {

    // MARK: - Properties

    /// The border properties (width, radius).
    public let border: Border

    /// The colors properties (color tokens).
    public let colors: Colors

    /// The layout properties (spacings).
    public let layout: Layout

    /// The opacity properties (dimmed state).
    public let opacity: Opacity

    /// The typography properties (font tokens).
    public let typography: Typography

    /// The size properties (theme-independent).
    public let size = Size()

    // MARK: - Initialization

    /// Creates a ProgressTrackerToken with the given theme.
    ///
    /// - Parameter theme: The theme to use for token values.
    public init(theme: any Theme) {
        self.border = .init(theme: theme)
        self.colors = .init(theme: theme)
        self.layout = .init(theme: theme)
        self.opacity = .init(theme: theme)
        self.typography = .init(theme: theme)
    }
}
