//
//  SelectionCardView.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// The internal container shared by the selection cards (``SparkRadioCard`` and ``SparkCheckboxCard``).
///
/// It displays the control (radio or checkbox) and either the title, the optional description and the optional addon,
/// or a custom content (one slot). It manages the styling of the card (intent, selected, pressed, disabled) from the ``SelectionCardToken``.
struct SelectionCardView<Control, Content>: View where Control: View, Content: View {

    // MARK: - Properties

    private let orientation: SelectionCardOrientation
    private let intent: SelectionControlsIntent
    private let isControlHidden: Bool
    private let title: String?
    private let description: String?
    private let isSelected: Bool
    private let isPressed: Bool
    private let control: () -> Control
    private let content: () -> Content

    @Environment(\.theme) private var theme

    // MARK: - Initialization

    /// Creates the card with a title, an optional description and an addon (displayed under the description).
    init(
        orientation: SelectionCardOrientation,
        intent: SelectionControlsIntent,
        isControlHidden: Bool = false,
        title: String,
        description: String?,
        isSelected: Bool,
        isPressed: Bool,
        @ViewBuilder control: @escaping () -> Control,
        @ViewBuilder addon: @escaping () -> Content
    ) {
        self.orientation = orientation
        self.intent = intent
        self.isControlHidden = isControlHidden
        self.title = title
        self.description = description
        self.isSelected = isSelected
        self.isPressed = isPressed
        self.control = control
        self.content = addon
    }

    /// Creates the card with a custom content (one slot), without title and description.
    init(
        orientation: SelectionCardOrientation,
        intent: SelectionControlsIntent,
        isControlHidden: Bool = false,
        isSelected: Bool,
        isPressed: Bool,
        @ViewBuilder control: @escaping () -> Control,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.orientation = orientation
        self.intent = intent
        self.isControlHidden = isControlHidden
        self.title = nil
        self.description = nil
        self.isSelected = isSelected
        self.isPressed = isPressed
        self.control = control
        self.content = content
    }

    // MARK: - View

    var body: some View {
        Group {
            switch self.orientation {
            case .horizontal:
                HStack(spacing: self.theme.selectionCardLayout.spacing) {
                    if !self.isControlHidden {
                        self.control()
                    }
                    self.contentView(alignment: .leading)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

            case .vertical:
                VStack(spacing: self.theme.selectionCardLayout.spacing) {
                    if !self.isControlHidden {
                        self.control()
                    }
                    self.contentView(alignment: .center)
                }
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
            }
        }
        .selectionCardContainer(
            intent: self.intent,
            isSelected: self.isSelected,
            isPressed: self.isPressed
        )
        .contentShape(Rectangle())
    }

    // MARK: - Subviews

    @ViewBuilder
    private func contentView(alignment: HorizontalAlignment) -> some View {
        if let title = self.title {
            VStack(alignment: alignment, spacing: self.theme.selectionCardLayout.contentSpacing) {
                Text(title)
                    .selectionCardTitle()

                if let description = self.description {
                    Text(description)
                        .selectionCardDescription()
                }

                self.content()
            }
            .fixedSize(horizontal: false, vertical: true)
        } else {
            self.content()
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
