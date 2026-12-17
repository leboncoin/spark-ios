//
//  SegmentedControlItemFramesPreferenceKey.swift
//  SparkComponentSegmentedControl
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Collects the bounds anchors of the rendered items,
/// used to position the selected indicator and to find the item under the finger.
struct SegmentedControlItemFramesPreferenceKey: PreferenceKey {

    // MARK: - Properties

    static var defaultValue: [AnyHashable: Anchor<CGRect>] = [:]

    // MARK: - Methods

    static func reduce(value: inout [AnyHashable: Anchor<CGRect>], nextValue: () -> [AnyHashable: Anchor<CGRect>]) {
        value.merge(nextValue()) { $1 }
    }
}
