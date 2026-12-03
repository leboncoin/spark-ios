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
/// It displays the control (radio or checkbox), the title, the optional description and the optional addon,
/// and manages the styling of the card (intent, selected, pressed, disabled) from the ``SelectionCardToken``.
struct SelectionCardView<Control, Addon>: View where Control: View, Addon: View {

    // MARK: - Properties

    private let orientation: SelectionCardOrientation
    private let intent: SelectionControlsIntent
    private let isControlHidden: Bool
    private let title: String
    private let description: String?
    private let isSelected: Bool
    private let isPressed: Bool
    private let control: () -> Control
    private let addon: () -> Addon

    @Environment(\.theme) private var theme

    // MARK: - Initialization

    init(
        orientation: SelectionCardOrientation,
        intent: SelectionControlsIntent,
        isControlHidden: Bool = false,
        title: String,
        description: String?,
        isSelected: Bool,
        isPressed: Bool,
        @ViewBuilder control: @escaping () -> Control,
        @ViewBuilder addon: @escaping () -> Addon
    ) {
        self.orientation = orientation
        self.intent = intent
        self.isControlHidden = isControlHidden
        self.title = title
        self.description = description
        self.isSelected = isSelected
        self.isPressed = isPressed
        self.control = control
        self.addon = addon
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

    private func contentView(alignment: HorizontalAlignment) -> some View {
        VStack(alignment: alignment, spacing: self.theme.selectionCardLayout.contentSpacing) {
            Text(self.title)
                .selectionCardTitle()

            if let description = self.description {
                Text(description)
                    .selectionCardDescription()
            }

            self.addon()
        }
        .fixedSize(horizontal: false, vertical: true)
    }
}
