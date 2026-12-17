//
//  VerticalAlignment+ProgressTrackerExtension.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension VerticalAlignment {

    /// Align the center of the indicator with the center of the first line of the label.
    static let progressTrackerFirstLine = VerticalAlignment(ProgressTrackerFirstLineAlignment.self)
}

// MARK: - Alignment

private enum ProgressTrackerFirstLineAlignment: AlignmentID {

    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        context[VerticalAlignment.center]
    }
}
