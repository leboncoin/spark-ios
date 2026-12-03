//
//  CheckboxCardContextTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Checkbox Card Context Tests")
struct CheckboxCardContextTests {

    // MARK: - Tests

    @Test("All cases should contain expected values")
    func allCasesShouldContainExpectedValues() {
        #expect(CheckboxCardContext.allCases == [.collecting, .renderer])
    }
}
