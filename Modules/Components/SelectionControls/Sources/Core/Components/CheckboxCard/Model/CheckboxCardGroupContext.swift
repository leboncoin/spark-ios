//
//  CheckboxCardGroupContext.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The values shared by a ``SparkCheckboxCardGroup`` with its ``SparkCheckboxCard``.
struct CheckboxCardGroupContext {

    // MARK: - Properties

    /// The selected tags of the group.
    var selection: Set<AnyHashable> = []
    /// The ordered tags of the cards of the group.
    var tags: [AnyHashable] = []
    /// Called when a card is tapped, with its tag. Toggles the selection of the card.
    var toggle: (AnyHashable) -> Void = { _ in }

    // MARK: - Methods

    /// Returns *true* if the tag is one of the selected ones.
    func isSelected(_ tag: AnyHashable) -> Bool {
        self.selection.contains(tag)
    }

    /// Returns the index of the tag in the group, *nil* if the tag is unknown.
    func index(of tag: AnyHashable) -> Int? {
        self.tags.firstIndex(of: tag)
    }
}
