//
//  RadioCardTagsPreferenceKey.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Collects the ordered tags of the ``SparkRadioCard`` of a ``SparkRadioCardGroup``.
struct RadioCardTagsPreferenceKey: PreferenceKey {

    // MARK: - Properties

    static var defaultValue: [AnyHashable] = []

    // MARK: - Methods

    static func reduce(value: inout [AnyHashable], nextValue: () -> [AnyHashable]) {
        value.append(contentsOf: nextValue())
    }
}
