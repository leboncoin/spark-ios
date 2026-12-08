//
//  ProgressBarToken+AnimationTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar

// MARK: - Tests

struct ProgressBarTokenAnimationTests {

    // MARK: - Properties

    private let token = ProgressBarToken.Animation()

    // MARK: - Tests

    @Test("Duration should return expected value")
    func durationShouldReturnExpectedValue() {
        #expect(self.token.duration == 0.4)
    }
}
