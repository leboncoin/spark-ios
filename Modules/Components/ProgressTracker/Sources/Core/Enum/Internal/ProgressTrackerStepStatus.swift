//
//  ProgressTrackerStepStatus.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The status of a step depending on the current step of the progress tracker.
enum ProgressTrackerStepStatus: CaseIterable {
    /// The step is before the current step.
    case completed
    /// The step is the current step.
    case current
    /// The step is after the current step.
    case upcoming

    // MARK: - Initialization

    /// Create the status of the step at the *index*, depending on the *currentIndex*.
    /// If there is no current index, all the steps are upcoming.
    init(index: Int, currentIndex: Int?) {
        guard let currentIndex else {
            self = .upcoming
            return
        }

        if index < currentIndex {
            self = .completed
        } else if index == currentIndex {
            self = .current
        } else {
            self = .upcoming
        }
    }
}
