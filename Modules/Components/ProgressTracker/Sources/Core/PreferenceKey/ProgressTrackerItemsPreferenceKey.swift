//
//  ProgressTrackerItemsPreferenceKey.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Collect the items of the progress tracker.
struct ProgressTrackerItemsPreferenceKey: PreferenceKey {

    // MARK: - Properties

    static var defaultValue: [ProgressTrackerItemInformation] = []

    // MARK: - Methods

    static func reduce(
        value: inout [ProgressTrackerItemInformation],
        nextValue: () -> [ProgressTrackerItemInformation]
    ) {
        value.append(contentsOf: nextValue())
    }
}
