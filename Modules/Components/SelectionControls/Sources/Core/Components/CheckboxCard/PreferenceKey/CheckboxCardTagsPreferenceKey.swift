//
//  CheckboxCardTagsPreferenceKey.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Collects the ordered tags of the ``SparkCheckboxCard`` of a ``SparkCheckboxCardGroup``.
struct CheckboxCardTagsPreferenceKey: PreferenceKey {

    // MARK: - Properties

    static var defaultValue: [AnyHashable] = []

    // MARK: - Methods

    static func reduce(value: inout [AnyHashable], nextValue: () -> [AnyHashable]) {
        value.append(contentsOf: nextValue())
    }
}
