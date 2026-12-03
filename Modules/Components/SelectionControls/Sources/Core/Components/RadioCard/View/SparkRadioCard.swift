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
            Rectangle()
                .hidden()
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
        .buttonStyle(PressedButtonStyle(isPressed: self.$isPressed))
        .accessibilityIdentifier(self.accessibilityIdentifier(tag: tag))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    // MARK: - Getter

    private func accessibilityIdentifier(tag: AnyHashable) -> String {
        guard let index = self.group.index(of: tag) else {
            return RadioCardAccessibilityIdentifier.view
        }

        return RadioCardAccessibilityIdentifier.item(at: index)
    }
}
