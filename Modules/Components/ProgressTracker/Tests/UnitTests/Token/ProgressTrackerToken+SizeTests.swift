//
//  ProgressTrackerToken+SizeTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

struct ProgressTrackerTokenSizeTests {

    // MARK: - Properties

    private let token = ProgressTrackerToken.Size()

    // MARK: - Tests

    @Test("Icon should return 16")
    func iconShouldReturn16() {
        #expect(self.token.icon == 16)
    }

    @Test("Track thickness should return 1")
    func trackThicknessShouldReturn1() {
        #expect(self.token.trackThickness == 1)
    }

    @Test("Track min length should return 1")
    func trackMinLengthShouldReturn1() {
        #expect(self.token.trackMinLength == 1)
    }

    @Test("Indicator should return expected size", arguments: [
        (ProgressTrackerIndicatorSize.small, CGFloat(16)),
        (.medium, 24),
        (.large, 32),
        (.custom(40), 40),
        (.custom(-10), 0)
    ])
    func indicatorShouldReturnExpectedSize(size: ProgressTrackerIndicatorSize, expected: CGFloat) {
        #expect(self.token.indicator(size) == expected)
    }

    @Test("Is indicator content visible should return expected value", arguments: [
        (ProgressTrackerIndicatorSize.small, false),
        (.medium, true),
        (.large, true),
        (.custom(20), false),
        (.custom(24), true),
        (.custom(48), true)
    ])
    func isIndicatorContentVisibleShouldReturnExpectedValue(size: ProgressTrackerIndicatorSize, expected: Bool) {
        #expect(self.token.isIndicatorContentVisible(size) == expected)
    }
}
