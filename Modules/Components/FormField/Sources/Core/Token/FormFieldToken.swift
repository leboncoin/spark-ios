//
//  FormFieldToken.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Token

/// Contains all token values for the ``SparkFormField``, grouped like the ``Theme``.
///
/// The ``FormFieldToken`` provides:
/// - **Colors** (``FormFieldToken/Colors``): title, required marker, description, clear button,
///   helper and counter color tokens
/// - **Typography** (``FormFieldToken/Typography``): title, required marker, description, clear button,
///   helper and counter font tokens
/// - **Opacity** (``FormFieldToken/Opacity``): opacity of the texts when the form field is disabled
/// - **Layout** (``FormFieldToken/Layout``): spacing between the subviews
/// - **Size constants** (``FormFieldToken/Size``): size of the icons
///
/// > Tip: The token is available from the theme with `theme.component.formField`.
/// > If you only need specific tokens, use the individual categories directly.
/// > For example, use `theme.component.formField.colors` if you only need color tokens.
///
/// ## Creating a Custom Form Field
///
/// ```swift
/// import SwiftUI
/// import SparkTheming
/// import SparkComponentFormField
///
/// struct CustomFormField: View {
///     let theme: any Theme
///     @State var text: String = ""
///
///     var body: some View {
///         let token = theme.component.formField
///
///         VStack(alignment: .leading, spacing: token.layout.spacing) {
///             Text("Email")
///                 .font(token.typography.title.font)
///                 .foregroundStyle(token.colors.title.color)
///
///             TextField("", text: $text)
///
///             Text("Invalid email")
///                 .font(token.typography.helper.font)
///                 .foregroundStyle(token.colors.helper(state: .error).color)
///         }
///     }
/// }
/// ```
///
public struct FormFieldToken: Equatable {

    // MARK: - Properties

    /// The colors properties (color tokens).
    public let colors: Colors

    /// The typography properties (font tokens).
    public let typography: Typography

    /// The layout properties (spacing).
    public let layout: Layout

    /// The opacity properties (dims).
    public let opacity: Opacity

    /// The size properties (theme-independent).
    public let size = Size()

    // MARK: - Initialization

    /// Creates a FormFieldToken with the given theme.
    ///
    /// - Parameter theme: The theme to use for token values.
    public init(theme: any Theme) {
        self.colors = .init(theme: theme)
        self.typography = .init(theme: theme)
        self.layout = .init(theme: theme)
        self.opacity = .init(theme: theme)
    }
}
