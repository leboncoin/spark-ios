//
//  RadioCardAccessibilityIdentifierTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Radio Card Accessibility Identifier Tests")
struct RadioCardAccessibilityIdentifierTests {

    // MARK: - Properties Tests

    @Test("View should return expected value")
    func viewShouldReturnExpectedValue() {
        #expect(RadioCardAccessibilityIdentifier.view == "spark-radio-card")
    }

    @Test("Group should return expected value")
    func groupShouldReturnExpectedValue() {
        #expect(RadioCardAccessibilityIdentifier.group == "spark-radio-card-group")
    }

    // MARK: - Method Tests

    @Test("Item at index should return expected value")
    func itemAtIndexShouldReturnExpectedValue() {
        #expect(RadioCardAccessibilityIdentifier.item(at: 2) == "spark-radio-card-2")
    }
}
