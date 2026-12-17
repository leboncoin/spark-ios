//
//  ProgressTrackerIndicatorContentTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker

struct ProgressTrackerIndicatorContentTests {

    // MARK: - Tests

    @Test("Default should return automatic")
    func defaultShouldReturnAutomatic() {
        guard case .automatic = ProgressTrackerIndicatorContent.default else {
            Issue.record("The default value should be automatic")
            return
        }
    }
}
