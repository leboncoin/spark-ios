//
//  ProgressBarToken.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Token

/// Contains all token values for the ProgressBar components
/// (``SparkProgressBar`` and ``SparkProgressBarIndeterminate``), grouped like the ``Theme``.
///
/// The ``ProgressBarToken`` provides:
/// - **Border properties** (``ProgressBarToken/Border``): radius
/// - **Colors** (``ProgressBarToken/Colors``): track and indicator color tokens
/// - **Opacity** (``ProgressBarToken/Opacity``): opacity of the indeterminate indicator
/// - **Size constants** (``ProgressBarToken/Size``): height of the track and indicator,
///   max width ratio of the indeterminate indicator
/// - **Animation constants** (``ProgressBarToken/Animation``): duration of the indeterminate animation
///
/// > Tip: The token is available from the theme with `theme.component.progressBar`.
/// > If you only need specific tokens, use the individual categories directly.
/// > For example, use `theme.component.progressBar.size` if you only need size constants.
///
/// ## Creating a Custom Progress Bar
///
/// ```swift
/// import SwiftUI
/// import SparkCommon
/// import SparkTheming
/// import SparkComponentProgressBar
///
/// struct CustomProgressBar: View {
///     let value: CGFloat
///     let theme: any Theme
///
///     var body: some View {
///         let token = theme.component.progressBar
///         let radius = token.border.radius(shape: .rounded)
///
///         GeometryReader { geometry in
///             RoundedRectangle(cornerRadius: radius)
///                 .fill(token.colors.track.color)
///                 .overlay(alignment: .leading) {
///                     RoundedRectangle(cornerRadius: radius)
///                         .fill(token.colors.indicator(intent: .main).color)
///                         .frame(width: geometry.size.width * value)
///                 }
///         }
///         .sparkFrame(height: token.size.height)
///     }
/// }
/// ```
///
public struct ProgressBarToken: Equatable {

    // MARK: - Properties

    /// The border properties (radius).
    public let border: Border

    /// The colors properties (color tokens).
    public let colors: Colors

    /// The opacity properties (theme-independent).
    public let opacity = Opacity()

    /// The size properties (theme-independent).
    public let size = Size()

    /// The animation properties (theme-independent).
    public let animation = Animation()

    // MARK: - Initialization

    /// Creates a ProgressBarToken with the given theme.
    ///
    /// - Parameter theme: The theme to use for token values.
    public init(theme: any Theme) {
        self.border = .init(theme: theme)
        self.colors = .init(theme: theme)
    }
}
