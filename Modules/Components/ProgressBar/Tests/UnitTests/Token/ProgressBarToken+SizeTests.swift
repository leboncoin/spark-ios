//
//  ProgressBarToken+SizeTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar

// MARK: - Tests

struct ProgressBarTokenSizeTests {

    // MARK: - Properties

    private let token = ProgressBarToken.Size()

    // MARK: - Tests

    @Test("Height should return expected value")
    func heightShouldReturnExpectedValue() {
        #expect(self.token.height == 4)
    }

    @Test("Indeterminate indicator max width ratio should return expected value")
    func indeterminateIndicatorMaxWidthRatioShouldReturnExpectedValue() {
        #expect(self.token.indeterminateIndicatorMaxWidthRatio == 0.5)
    }
}
