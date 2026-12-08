//
//  ProgressBarToken+OpacityTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar

// MARK: - Tests

struct ProgressBarTokenOpacityTests {

    // MARK: - Properties

    private let token = ProgressBarToken.Opacity()

    // MARK: - Tests

    @Test("Indeterminate indicator when animated should return one")
    func indeterminateIndicatorWhenAnimatedShouldReturnOne() {
        #expect(self.token.indeterminateIndicator(isAnimated: true) == 1)
    }

    @Test("Indeterminate indicator when not animated should return zero")
    func indeterminateIndicatorWhenNotAnimatedShouldReturnZero() {
        #expect(self.token.indeterminateIndicator(isAnimated: false) == 0)
    }
}
