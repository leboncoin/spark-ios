//
//  ProgressTrackerStep.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The state of a step rendered by the progress tracker.
struct ProgressTrackerStep: Equatable {

    // MARK: - Properties

    let index: Int
    let status: ProgressTrackerStepStatus
    let isEnabled: Bool
    let isPressed: Bool

    // MARK: - Getter

    /// The current step is the selected step.
    var isSelected: Bool {
        self.status == .current
    }

    /// The upcoming or the disabled steps are dimmed.
    var isDimmed: Bool {
        !self.isEnabled || self.status == .upcoming
    }

    // MARK: - Initialization

    init(
        index: Int = 0,
        status: ProgressTrackerStepStatus = .upcoming,
        isEnabled: Bool = true,
        isPressed: Bool = false
    ) {
        self.index = index
        self.status = status
        self.isEnabled = isEnabled
        self.isPressed = isPressed
    }
}
