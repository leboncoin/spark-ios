//
//  SelectionCardOrientationTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Selection Card Orientation Tests")
struct SelectionCardOrientationTests {

    // MARK: - Properties Tests

    @Test("Default should return horizontal")
    func defaultShouldReturnHorizontal() {
        // GIVEN / WHEN
        let result = SelectionCardOrientation.default

        // THEN
        #expect(result == .horizontal)
    }

    @Test("All cases should contain horizontal and vertical")
    func allCasesShouldContainHorizontalAndVertical() {
        #expect(SelectionCardOrientation.allCases == [.horizontal, .vertical])
    }
}
