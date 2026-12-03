//
//  CheckboxCardAccessibilityIdentifierTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Checkbox Card Accessibility Identifier Tests")
struct CheckboxCardAccessibilityIdentifierTests {

    // MARK: - Properties Tests

    @Test("View should return expected value")
    func viewShouldReturnExpectedValue() {
        #expect(CheckboxCardAccessibilityIdentifier.view == "spark-checkbox-card")
    }

    @Test("Group should return expected value")
    func groupShouldReturnExpectedValue() {
        #expect(CheckboxCardAccessibilityIdentifier.group == "spark-checkbox-card-group")
    }

    // MARK: - Method Tests

    @Test("Item at index should return expected value")
    func itemAtIndexShouldReturnExpectedValue() {
        #expect(CheckboxCardAccessibilityIdentifier.item(at: 2) == "spark-checkbox-card-2")
    }
}
