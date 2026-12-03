//
//  RadioCardTagsPreferenceKeyTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Radio Card Tags Preference Key Tests")
struct RadioCardTagsPreferenceKeyTests {

    // MARK: - Tests

    @Test("Default value should be empty")
    func defaultValueShouldBeEmpty() {
        #expect(RadioCardTagsPreferenceKey.defaultValue.isEmpty)
    }

    @Test("Reduce should append the next values in order")
    func reduceShouldAppendTheNextValuesInOrder() {
        // GIVEN
        var value: [AnyHashable] = [AnyHashable(0)]

        // WHEN
        RadioCardTagsPreferenceKey.reduce(value: &value) { [AnyHashable(1)] }
        RadioCardTagsPreferenceKey.reduce(value: &value) { [AnyHashable(2)] }

        // THEN
        #expect(value == [AnyHashable(0), AnyHashable(1), AnyHashable(2)])
    }
}
