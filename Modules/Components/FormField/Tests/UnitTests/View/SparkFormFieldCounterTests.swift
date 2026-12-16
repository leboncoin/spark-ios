//
//  SparkFormFieldCounterTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField

@MainActor
struct SparkFormFieldCounterTests {

    // MARK: - Tests

    @Test(
        "Text should be value/limit",
        arguments: [
            (value: 0, limit: 100, expected: "0/100"),
            (value: 12, limit: 100, expected: "12/100"),
            (value: 120, limit: 100, expected: "120/100")
        ]
    )
    func text(value: Int, limit: Int, expected: String) {
        // GIVEN / WHEN
        let counter = SparkFormFieldCounter(value: value, limit: limit)

        // THEN
        #expect(counter.text == expected)
        #expect(counter.value == value)
        #expect(counter.limit == limit)
        #expect(counter.accessibilityText.contains("\(value)"))
        #expect(counter.accessibilityText.contains("\(limit)"))
    }
}
