//
//  ProgressTrackerGetSpacingsUseCaseDeprecated.swift
//  SparkComponentProgressTracker
//
//  Created by Michael Zimmermann on 24.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import SparkTheming

// sourcery: AutoMockable
protocol ProgressTrackerGetSpacingsUseCaseableDeprecated {

    func execute(spacing: any LayoutSpacing, orientation: ProgressTrackerOrientation) -> ProgressTrackerSpacingDeprecated
}

/// A use case returning the spacings between the progress tracker indicators
struct ProgressTrackerGetSpacingsUseCaseDeprecated: ProgressTrackerGetSpacingsUseCaseableDeprecated {

    func execute(spacing: any LayoutSpacing, orientation: ProgressTrackerOrientation) -> ProgressTrackerSpacingDeprecated {

        switch orientation {
        case .horizontal: return ProgressTrackerSpacingDeprecated(
            trackIndicatorSpacing: spacing.small,
            minLabelSpacing: spacing.medium)
        case .vertical: return ProgressTrackerSpacingDeprecated(
            trackIndicatorSpacing: spacing.small,
            minLabelSpacing: spacing.medium)
        }

    }

}
