//
//  ChipToken+ScaleEffectTests.swift
//  SparkComponentChipUnitTests
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentChip

// MARK: - Tests

struct ChipTokenScaleEffectTests {

    // MARK: - Properties

    private let token = ChipToken.ScaleEffect()

    // MARK: - Tests

    @Test("Value should return expected scale", arguments: [
        (isPressed: true, expected: CGFloat(1.04)),
        (isPressed: false, expected: CGFloat(1.0))
    ])
    func valueShouldReturnExpectedScale(isPressed: Bool, expected: CGFloat) {
        // GIVEN / WHEN
        let result = self.token.value(isPressed: isPressed)

        // THEN
        #expect(result == expected)
    }
}
