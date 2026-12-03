//
//  SelectionCardToken.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Token

/// Contains all token values for the SelectionCard component, grouped like the ``Theme``.
///
/// The selection card is the shared container of the ``SparkRadioCard`` and the ``SparkCheckboxCard``.
///
/// The ``SelectionCardToken`` provides:
/// - **Border properties** (``SelectionCardToken/Border``): container width and radius
/// - **Colors** (``SelectionCardToken/Colors``): container (background, border), title and description color tokens
/// - **Layout properties** (``SelectionCardToken/Layout``): paddings and spacings
/// - **Opacity** (``SelectionCardToken/Opacity``): opacity for enabled and disabled states
/// - **Typography** (``SelectionCardToken/Typography``): font tokens of the title and the description
/// - **Scale effect** (``SelectionCardToken/ScaleEffect``): scale of the pressed card
/// - **Animation constants** (``SelectionCardToken/Animation``): durations and animations
///
/// > Tip: The token is available from the theme with `theme.component.selectionCard`.
/// > If you only need specific tokens, use the individual categories directly.
/// > For example, use `theme.component.selectionCard.colors` if you only need color tokens,
/// > or `theme.component.selectionCard.border` for border properties.
///
/// ## Creating a Custom Selection Card
///
/// ```swift
/// import SwiftUI
/// import SparkCommon
/// import SparkTheming
/// import SparkComponentSelectionControls
///
/// struct CustomSelectionCard: View {
///     let title: String
///     let isSelected: Bool
///     let isPressed: Bool
///     let theme: any Theme
///
///     var body: some View {
///         let token = theme.component.selectionCard
///
///         Text(title)
///             .font(token.typography.title)
///             .foregroundStyle(token.colors.title)
///             .sparkPadding(token.layout.padding)
///             .background(token.colors.containerBackground(isPressed: isPressed))
///             .sparkBorder(
///                 width: token.border.containerWidth(isSelected: isSelected),
///                 radius: token.border.containerRadius,
///                 colorToken: token.colors.containerBorder(intent: .support, isSelected: isSelected)
///             )
///             .scaleEffect(token.scaleEffect.value(isPressed: isPressed))
///     }
/// }
/// ```
///
public struct SelectionCardToken: Equatable {

    // MARK: - Properties

    /// The border properties (width, radius).
    public let border: Border

    /// The colors properties (color tokens).
    public let colors: Colors

    /// The layout properties (padding, spacing).
    public let layout: Layout

    /// The opacity properties (enabled and disabled states).
    public let opacity: Opacity

    /// The typography properties (font tokens).
    public let typography: Typography

    /// The scale effect properties (theme-independent).
    public let scaleEffect = ScaleEffect()

    /// The animation properties (theme-independent).
    public let animation = Animation()

    // MARK: - Initialization

    /// Creates a SelectionCardToken with the given theme.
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
