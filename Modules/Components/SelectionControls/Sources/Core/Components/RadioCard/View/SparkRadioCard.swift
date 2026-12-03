//
//  SparkRadioCard.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// A single card within a ``SparkRadioCardGroup``.
///
/// The card displays a radio button (can be hidden with ``sparkRadioCardIsRadioButtonHidden(_:)``),
/// a title, an optional description and an optional addon.
/// Each card must have a unique tag value that identifies it in the group.
///
/// > The card is only displayed inside a ``SparkRadioCardGroup``.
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
/// SparkRadioCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
/// ```
///
/// ### With an addon
///
/// ```swift
/// SparkRadioCard(tag: 0, title: "Carte bancaire") {
///     Image("visa")
/// }
/// ```
///
/// ### With the error intent
///
/// The intent is applied on the border of the card and on the control.
///
/// ```swift
/// SparkRadioCard(tag: 0, title: "Carte bancaire")
///     .sparkRadioButtonIntent(.error)
/// ```
///
/// ### Disabled
///
/// ```swift
/// SparkRadioCard(tag: 0, title: "Carte bancaire")
///     .disabled(true)
/// ```
///
public struct SparkRadioCard<Tag, Addon>: View where Tag: Hashable, Addon: View {

    // MARK: - Properties

    private let tag: Tag
    private let title: String
    private let description: String?
    private let addon: () -> Addon

    @Environment(\.radioCardContext) private var context
    @Environment(\.radioCardGroup) private var group
    @Environment(\.radioCardOrientation) private var orientation
    @Environment(\.radioCardIsRadioButtonHidden) private var isRadioButtonHidden
    @Environment(\.radioButtonIntent) private var intent
    @Environment(\.isEnabled) private var isEnabled

    @State private var isPressed = false

    // MARK: - Initialization

    /// Creates a radio card with a title and an optional description.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this card in the group.
    ///   - title: The title of the card.
    ///   - description: The optional description of the card. Default is *nil*.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkRadioCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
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

    /// Creates a radio card with a title, an optional description and an addon.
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
    /// SparkRadioCard(tag: 0, title: "Carte bancaire") {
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
            // Used only to collect the list of tags in SparkRadioCardGroup
            // Zero sized: nothing is displayed if the card is used outside of a group
            Color.clear
                .frame(width: 0, height: 0)
                .preference(key: RadioCardTagsPreferenceKey.self, value: [AnyHashable(self.tag)])

        case .renderer:
            self.cardButton()
        }
    }

    // MARK: - Subviews

    private func cardButton() -> some View {
        let tag = AnyHashable(self.tag)
        let isSelected = self.group.isSelected(tag)

        return Button {
            self.group.select(tag)
        } label: {
            SelectionCardView(
                orientation: self.orientation,
                intent: self.intent,
                isControlHidden: self.isRadioButtonHidden,
                title: self.title,
                description: self.description,
                isSelected: isSelected,
                isPressed: self.isPressed,
                control: {
                    SparkRadioButton(isSelected: .constant(isSelected))
                        // The card manages the disabled opacity
                        .environment(\.isEnabled, true)
                        .radioButtonIsPressed(self.isPressed)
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
            return RadioCardAccessibilityIdentifier.view
        }

        return RadioCardAccessibilityIdentifier.item(at: index)
    }
}
