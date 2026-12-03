//
//  Set+CheckboxCardToggleExtension.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension Set {

    // MARK: - Methods

    /// Returns the selection with the tag inserted if it is not selected, or removed if it is selected.
    /// Returns *nil* if the type of the tag is not the type of the selection.
    func toggled(tag: AnyHashable) -> Self? {
        guard let value = tag.base as? Element else {
            return nil
        }

        var selection = self
        if selection.contains(value) {
            selection.remove(value)
        } else {
            selection.insert(value)
        }
        return selection
    }
}
