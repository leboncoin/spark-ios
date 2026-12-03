//
//  Set+CheckboxCardToggleExtensionTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Set Checkbox Card Toggle Extension Tests")
struct SetCheckboxCardToggleExtensionTests {

    // MARK: - Tests

    @Test("Toggled should return expected selection", arguments: [
        (selection: Set<Int>(), tag: 1, expected: Set([1])),
        (selection: Set([0, 2]), tag: 1, expected: Set([0, 1, 2])),
        (selection: Set([0, 1, 2]), tag: 1, expected: Set([0, 2])),
        (selection: Set([1]), tag: 1, expected: Set<Int>())
    ])
    func toggledShouldReturnExpectedSelection(selection: Set<Int>, tag: Int, expected: Set<Int>) {
        #expect(selection.toggled(tag: AnyHashable(tag)) == expected)
    }

    @Test("Toggled should return nil when the tag type is not the selection type")
    func toggledShouldReturnNilWhenTheTagTypeIsNotTheSelectionType() {
        // GIVEN
        let selection: Set<Int> = [1]

        // WHEN / THEN
        #expect(selection.toggled(tag: AnyHashable(Int64(1))) == nil)
        #expect(selection.toggled(tag: AnyHashable("1")) == nil)
    }
}
