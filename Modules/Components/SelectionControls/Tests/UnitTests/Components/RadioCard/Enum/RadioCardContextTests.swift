//
//  RadioCardContextTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Radio Card Context Tests")
struct RadioCardContextTests {

    // MARK: - Tests

    @Test("All cases should contain expected values")
    func allCasesShouldContainExpectedValues() {
        #expect(RadioCardContext.allCases == [.collecting, .renderer])
    }
}
