//
//  ProgressTrackerStepTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker

struct ProgressTrackerStepTests {

    // MARK: - Tests

    @Test("Is selected should return true only for the current status", arguments: ProgressTrackerStepStatus.allCases)
    func isSelectedShouldReturnTrueOnlyForTheCurrentStatus(status: ProgressTrackerStepStatus) {
        #expect(ProgressTrackerStep(status: status).isSelected == (status == .current))
    }

    @Test("Is dimmed should return expected value", arguments: ProgressTrackerStepStatus.allCases, [true, false])
    func isDimmedShouldReturnExpectedValue(status: ProgressTrackerStepStatus, isEnabled: Bool) {
        let step = ProgressTrackerStep(status: status, isEnabled: isEnabled)
        #expect(step.isDimmed == (!isEnabled || status == .upcoming))
    }

    @Test("Init with default values should set default properties")
    func initWithDefaultValuesShouldSetDefaultProperties() {
        let step = ProgressTrackerStep()

        #expect(step.index == 0)
        #expect(step.status == .upcoming)
        #expect(step.isEnabled)
        #expect(!step.isPressed)
    }
}
