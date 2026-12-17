//
//  ProgressTrackerTrack.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The track (separator) displayed between two indicators.
struct ProgressTrackerTrack: View {

    // MARK: - Properties

    let isVisible: Bool
    let isDimmed: Bool

    // MARK: - View

    var body: some View {
        Rectangle()
            .progressTrackerTrack(isVisible: self.isVisible, isDimmed: self.isDimmed)
    }
}
