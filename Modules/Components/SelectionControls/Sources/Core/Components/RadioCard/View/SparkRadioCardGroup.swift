//
//  SparkRadioCardGroup.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

/// A Spark radio card group lets the user select exactly **one** option, displayed as a list of cards.
///
/// The whole card is tappable. The cards are stacked vertically.
///
/// ## Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkRadioCardGroup(selection: self.$selection) {
///             SparkRadioCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
///             SparkRadioCard(tag: 1, title: "Virement bancaire", description: "Payez par virement.")
///             SparkRadioCard(tag: 2, title: "Portefeuille numérique")
///                 .disabled(true)
///         }
///         .sparkRadioCardOrientation(.horizontal)
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **orientation** : ``sparkRadioCardOrientation(_:)`` (View extension)
///
/// > If these values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Accessibility
///
/// Each card is a button, with the **selected** trait when it is selected.
/// If the group has no visible label, add an `accessibilityLabel` on the group.
///
public struct SparkRadioCardGroup<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {

    // MARK: - Properties

    @Binding private var selection: SelectionValue
    private let content: () -> Content

    @Environment(\.theme) private var theme

    @State private var tags: [AnyHashable] = []

    // MARK: - Initialization

    /// Creates a radio card group to select one card.
    ///
    /// - Parameters:
    ///   - selection: The binding value that determines the currently-selected card.
    ///   - content: A view builder closure that produces the cards of the group.
    ///   Use ``SparkRadioCard`` instances to define each card.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var selection = 0
    ///
    ///     var body: some View {
    ///         SparkRadioCardGroup(selection: self.$selection) {
    ///             SparkRadioCard(tag: 0, title: "Carte bancaire")
    ///             SparkRadioCard(tag: 1, title: "Virement bancaire")
    ///         }
    ///         .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    public init(
        selection: Binding<SelectionValue>,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._selection = selection
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        VStack(spacing: self.theme.selectionCardLayout.groupSpacing) {
            self.content()
                .radioCardContext(.renderer)
        }
        .radioCardGroup(.init(
            selection: AnyHashable(self.selection),
            tags: self.tags,
            select: { tag in
                guard let value = tag.base as? SelectionValue, self.selection != value else {
                    return
                }

                withOptionalAnimation(self.theme.selectionCardAnimation.selection) {
                    self.selection = value
                }
            }
        ))
        .background(
            self.content()
                .hidden()
                .radioCardContext(.collecting)
                .onPreferenceChange(RadioCardTagsPreferenceKey.self) { value in
                    self.tags = value
                }
        )
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier(RadioCardAccessibilityIdentifier.group)
        .sparkVisualIdentification()
    }
}
