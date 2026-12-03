//
//  CheckboxCardGroupContextTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Checkbox Card Group Context Tests")
struct CheckboxCardGroupContextTests {

    // MARK: - Properties

    private let context = CheckboxCardGroupContext(
        selection: [AnyHashable(1), AnyHashable(2)],
        tags: [AnyHashable(0), AnyHashable(1), AnyHashable(2)]
    )

    // MARK: - Tests

    @Test("Is selected should return expected value", arguments: [
        (tag: 1, expected: true),
        (tag: 2, expected: true),
        (tag: 0, expected: false)
    ])
    func isSelectedShouldReturnExpectedValue(tag: Int, expected: Bool) {
        #expect(self.context.isSelected(AnyHashable(tag)) == expected)
    }

    @Test("Index of should return expected value", arguments: [
        (tag: 2, expected: Int?.some(2)),
        (tag: 5, expected: Int?.none)
    ])
    func indexOfShouldReturnExpectedValue(tag: Int, expected: Int?) {
        #expect(self.context.index(of: AnyHashable(tag)) == expected)
    }

    @Test("Toggle should call the closure with the tag")
    func toggleShouldCallTheClosureWithTheTag() {
        // GIVEN
        var toggledTag: AnyHashable?
        var context = self.context
        context.toggle = { toggledTag = $0 }

        // WHEN
        context.toggle(AnyHashable(2))

        // THEN
        #expect(toggledTag == AnyHashable(2))
    }
}
