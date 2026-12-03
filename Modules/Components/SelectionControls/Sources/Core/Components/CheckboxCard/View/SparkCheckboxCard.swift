//
//  SparkCheckboxCard.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// A single card within a ``SparkCheckboxCardGroup``.
///
/// The card displays a checkbox (can be hidden with ``sparkCheckboxCardIsCheckboxHidden(_:)``),
/// a title, an optional description and an optional addon.
/// Each card must have a unique tag value that identifies it in the group.
///
/// > The card is only displayed inside a ``SparkCheckboxCardGroup``.
/// Outside of a group, nothing is displayed.
///
/// > The type of the **tag** must be the same as the type of the **selection** of the group
/// (`Int` with `Int`, not `Int` with `Int64` for example), otherwise the card can't be selected.
/// Each tag must be unique in the group.
///
/// ## Accessibility
///
/// The card is a button, with an accessibility value (*selected* / *not selected*).
/// The title, the description and the addon are combined in the label of the button.
/// If the addon is decorative (logo, icon, ...), hide it with `.accessibilityHidden(true)`,
/// otherwise set an `accessibilityLabel` on it (an `Image(systemName:)` is read with its symbol name).
///
/// ## Example of usage
///
/// ### With a title and a description
///
/// ```swift
/// SparkCheckboxCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
/// ```
///
/// ### With an addon
///
/// ```swift
/// SparkCheckboxCard(tag: 0, title: "Carte bancaire") {
///     Image("visa")
/// }
/// ```
///
/// ### With the error intent
///
/// The intent is applied on the border of the card and on the control.
///
/// ```swift
/// SparkCheckboxCard(tag: 0, title: "Carte bancaire")
///     .sparkCheckboxIntent(.error)
/// ```
///
/// ### Disabled
///
/// ```swift
/// SparkCheckboxCard(tag: 0, title: "Carte bancaire")
///     .disabled(true)
/// ```
///
public struct SparkCheckboxCard<Tag, Addon>: View where Tag: Hashable, Addon: View {

    // MARK: - Properties

    private let tag: Tag
    private let title: String
    private let description: String?
    private let addon: () -> Addon

    @Environment(\.checkboxCardContext) private var context
    @Environment(\.checkboxCardGroup) private var group
    @Environment(\.checkboxCardOrientation) private var orientation
    @Environment(\.checkboxCardIsCheckboxHidden) private var isCheckboxHidden
    @Environment(\.checkboxIntent) private var intent
    @Environment(\.isEnabled) private var isEnabled

    @State private var isPressed = false

    // MARK: - Initialization

    /// Creates a checkbox card with a title and an optional description.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this card in the group.
    ///   - title: The title of the card.
    ///   - description: The optional description of the card. Default is *nil*.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkCheckboxCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
    /// ```
    public init(
        tag: Tag,
        title: String,
        description: String? = nil
    ) where Addon == EmptyView {
        self.init(
            tag: tag,
            title: title,
            description: description,
            addon: { EmptyView() }
        )
    }

    /// Creates a checkbox card with a title, an optional description and an addon.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this card in the group.
    ///   - title: The title of the card.
    ///   - description: The optional description of the card. Default is *nil*.
    ///   - addon: A view builder that creates the addon (text, logo, image, ...) displayed under the description.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkCheckboxCard(tag: 0, title: "Carte bancaire") {
    ///     Image("visa")
    /// }
    /// ```
    public init(
        tag: Tag,
        title: String,
        description: String? = nil,
        @ViewBuilder addon: @escaping () -> Addon
    ) {
        self.tag = tag
        self.title = title
        self.description = description
        self.addon = addon
    }

    // MARK: - View

    public var body: some View {
        switch self.context {
        case .collecting:
            // Used only to collect the list of tags in SparkCheckboxCardGroup
            // Zero sized: nothing is displayed if the card is used outside of a group
            Color.clear
                .frame(width: 0, height: 0)
                .preference(key: CheckboxCardTagsPreferenceKey.self, value: [AnyHashable(self.tag)])

        case .renderer:
            self.cardButton()
        }
    }

    // MARK: - Subviews

    private func cardButton() -> some View {
        let tag = AnyHashable(self.tag)
        let isSelected = self.group.isSelected(tag)

        return Button {
            self.group.toggle(tag)
        } label: {
            SelectionCardView(
                orientation: self.orientation,
                intent: self.intent,
                isControlHidden: self.isCheckboxHidden,
                title: self.title,
                description: self.description,
                isSelected: isSelected,
                isPressed: self.isPressed,
                control: {
                    SparkCheckbox(isSelected: .constant(isSelected))
                        // The card manages the disabled opacity
                        .environment(\.isEnabled, true)
                        .checkboxIsPressed(self.isPressed)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                },
                addon: self.addon
            )
        }
        // The pressed state is already animated by the card container (token animation)
        .buttonStyle(PressedButtonStyle(isPressed: self.$isPressed, animationDuration: 0))
        .accessibilityIdentifier(self.accessibilityIdentifier(tag: tag))
        .accessibilityValue(String.accessibilityValue(isSelected: isSelected))
    }

    // MARK: - Getter

    private func accessibilityIdentifier(tag: AnyHashable) -> String {
        guard let index = self.group.index(of: tag) else {
            return CheckboxCardAccessibilityIdentifier.view
        }

        return CheckboxCardAccessibilityIdentifier.item(at: index)
    }
}
