//
//  ChipToken+AnimationTests.swift
//  SparkComponentChipUnitTests
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentChip

// MARK: - Tests

struct ChipTokenAnimationTests {

    // MARK: - Tests

    @Test("Pressed duration should return expected value")
    func pressedDurationShouldReturnExpectedValue() {
        // GIVEN / WHEN
        let token = ChipToken.Animation()

        // THEN
        #expect(token.pressedDuration == 0.15)
    }
}
