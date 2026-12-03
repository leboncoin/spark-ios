//
//  SparkCheckboxCardGroup.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon
import SparkTheming

/// A Spark checkbox card group lets the user select **zero, one or many** options, displayed as a list of cards.
///
/// The whole card is tappable. The cards are stacked vertically.
///
/// ## Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection: Set<Int> = [0]
///
///     var body: some View {
///         SparkCheckboxCardGroup(selection: self.$selection) {
///             SparkCheckboxCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
///             SparkCheckboxCard(tag: 1, title: "Virement bancaire", description: "Payez par virement.")
///             SparkCheckboxCard(tag: 2, title: "Portefeuille numérique")
///                 .disabled(true)
///         }
///         .sparkCheckboxCardOrientation(.horizontal)
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **orientation** : ``sparkCheckboxCardOrientation(_:)`` (View extension)
/// - **checkbox hidden** : ``sparkCheckboxCardIsCheckboxHidden(_:)`` (View extension)
/// - **checkbox intent** : ``sparkCheckboxIntent(_:)`` (View extension), applied on the border of the cards
/// and on the checkboxes
///
/// > If these values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Selection
///
/// The type of the **tag** of each card must be the same as the **selection** type
/// (`Int` with `Int`, not `Int` with `Int64` for example), otherwise the card can't be selected.
/// Each tag must be unique in the group.
///
/// ## Accessibility
///
/// Each card is a button, with an accessibility value (*selected* / *not selected*).
/// If the group has no visible label, add an `accessibilityLabel` on the group.
///
public struct SparkCheckboxCardGroup<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {

    // MARK: - Properties

    @Binding private var selection: Set<SelectionValue>
    private let content: () -> Content

    @Environment(\.theme) private var theme

    @State private var tags: [AnyHashable] = []

    // MARK: - Initialization

    /// Creates a checkbox card group to select many cards.
    ///
    /// - Parameters:
    ///   - selection: The binding value that determines the currently-selected cards.
    ///   - content: A view builder closure that produces the cards of the group.
    ///   Use ``SparkCheckboxCard`` instances to define each card.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var selection: Set<Int> = [0]
    ///
    ///     var body: some View {
    ///         SparkCheckboxCardGroup(selection: self.$selection) {
    ///             SparkCheckboxCard(tag: 0, title: "Carte bancaire")
    ///             SparkCheckboxCard(tag: 1, title: "Virement bancaire")
    ///         }
    ///         .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    public init(
        selection: Binding<Set<SelectionValue>>,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._selection = selection
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        VStack(spacing: self.theme.selectionCardLayout.groupSpacing) {
            self.content()
                .checkboxCardContext(.renderer)
        }
        .checkboxCardGroup(.init(
            selection: Set(self.selection.map(AnyHashable.init)),
            tags: self.tags,
            toggle: { tag in
                guard let selection = self.selection.toggled(tag: tag) else {
                    return
                }

                withOptionalAnimation(self.theme.selectionCardAnimation.selection) {
                    self.selection = selection
                }
            }
        ))
        // The content is built a second time (hidden) only to collect the ordered tags of the cards.
        // Avoid side effects (onAppear, tasks, ...) in the cards content.
        .background(
            self.content()
                .hidden()
                .checkboxCardContext(.collecting)
                .onPreferenceChange(CheckboxCardTagsPreferenceKey.self) { value in
                    self.tags = value
                }
        )
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier(CheckboxCardAccessibilityIdentifier.group)
        .sparkVisualIdentification()
    }
}
