//
//  SelectionCardToken+ScaleEffectTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentSelectionControls

// MARK: - Tests

struct SelectionCardTokenScaleEffectTests {

    // MARK: - Properties

    private let token = SelectionCardToken.ScaleEffect()

    // MARK: - Tests

    @Test("Value should return expected scale", arguments: [
        (isPressed: true, expected: CGFloat(1.02)),
        (isPressed: false, expected: CGFloat(1.0))
    ])
    func valueShouldReturnExpectedScale(isPressed: Bool, expected: CGFloat) {
        // GIVEN / WHEN
        let result = self.token.value(isPressed: isPressed)

        // THEN
        #expect(result == expected)
    }
}
