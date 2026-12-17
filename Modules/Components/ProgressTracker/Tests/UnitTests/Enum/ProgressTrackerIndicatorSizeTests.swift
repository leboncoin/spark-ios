//
//  ProgressTrackerIndicatorSizeTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker

struct ProgressTrackerIndicatorSizeTests {

    // MARK: - Tests

    @Test("Default should return large")
    func defaultShouldReturnLarge() {
        #expect(ProgressTrackerIndicatorSize.default == .large)
    }
}
