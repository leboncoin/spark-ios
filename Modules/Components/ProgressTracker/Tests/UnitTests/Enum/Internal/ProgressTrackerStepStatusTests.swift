//
//  ProgressTrackerStepStatusTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker

struct ProgressTrackerStepStatusTests {

    // MARK: - Tests

    @Test("Init should return expected status", arguments: [
        (0, 1 as Int?, ProgressTrackerStepStatus.completed),
        (1, 1, .current),
        (2, 1, .upcoming),
        (0, nil, .upcoming)
    ])
    func initShouldReturnExpectedStatus(index: Int, currentIndex: Int?, expected: ProgressTrackerStepStatus) {
        #expect(ProgressTrackerStepStatus(index: index, currentIndex: currentIndex) == expected)
    }
}
