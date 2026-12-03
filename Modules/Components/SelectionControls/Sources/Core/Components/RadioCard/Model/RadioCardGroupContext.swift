//
//  RadioCardGroupContext.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The values shared by a ``SparkRadioCardGroup`` with its ``SparkRadioCard``.
struct RadioCardGroupContext {

    // MARK: - Properties

    /// The selected tag of the group.
    var selection: AnyHashable?
    /// The ordered tags of the cards of the group.
    var tags: [AnyHashable] = []
    /// Called when a card is tapped, with its tag.
    var select: (AnyHashable) -> Void = { _ in }

    // MARK: - Methods

    /// Returns *true* if the tag is the selected one.
    func isSelected(_ tag: AnyHashable) -> Bool {
        self.selection == tag
    }

    /// Returns the index of the tag in the group, *nil* if the tag is unknown.
    func index(of tag: AnyHashable) -> Int? {
        self.tags.firstIndex(of: tag)
    }
}
