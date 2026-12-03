//
//  AnyHashable+RadioCardSelectionExtension.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension AnyHashable {

    // MARK: - Methods

    /// Returns the new selection from the tag.
    /// Returns *nil* if the tag is already the current selection
    /// or if the type of the tag is not the type of the selection.
    func radioCardSelection<Value>(current: Value) -> Value? where Value: Hashable {
        guard let value = self.base as? Value, value != current else {
            return nil
        }

        return value
    }
}
