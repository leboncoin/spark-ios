//
//  RadioCardGroupContextTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("Radio Card Group Context Tests")
struct RadioCardGroupContextTests {

    // MARK: - Properties

    private let context = RadioCardGroupContext(
        selection: AnyHashable(1),
        tags: [AnyHashable(0), AnyHashable(1), AnyHashable(2)]
    )

    // MARK: - Tests

    @Test("Is selected should return expected value", arguments: [
        (tag: 1, expected: true),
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

    @Test("Select should call the closure with the tag")
    func selectShouldCallTheClosureWithTheTag() {
        // GIVEN
        var selectedTag: AnyHashable?
        var context = self.context
        context.select = { selectedTag = $0 }

        // WHEN
        context.select(AnyHashable(2))

        // THEN
        #expect(selectedTag == AnyHashable(2))
    }
}
