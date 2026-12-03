//
//  CheckboxCardTagsPreferenceKeyTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Checkbox Card Tags Preference Key Tests")
struct CheckboxCardTagsPreferenceKeyTests {

    // MARK: - Tests

    @Test("Default value should be empty")
    func defaultValueShouldBeEmpty() {
        #expect(CheckboxCardTagsPreferenceKey.defaultValue.isEmpty)
    }

    @Test("Reduce should append the next values in order")
    func reduceShouldAppendTheNextValuesInOrder() {
        // GIVEN
        var value: [AnyHashable] = [AnyHashable(0)]

        // WHEN
        CheckboxCardTagsPreferenceKey.reduce(value: &value) { [AnyHashable(1)] }
        CheckboxCardTagsPreferenceKey.reduce(value: &value) { [AnyHashable(2)] }

        // THEN
        #expect(value == [AnyHashable(0), AnyHashable(1), AnyHashable(2)])
    }
}
