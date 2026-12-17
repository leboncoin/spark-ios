//
//  String+LocalizedExtensionTests.swift
//  SparkComponentFormField
//
//  Created by robin.lemaire on 16/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import Testing
@testable import SparkComponentFormField

@Suite("String Localized Extension Tests")
struct StringLocalizedExtensionTests {

    // MARK: - Tests

    @Test("Clear")
    func clear() {
        #expect(String.clear == String(localized: "clear", bundle: .current))
    }

    @Test("Required")
    func required() {
        #expect(String.required == String(localized: "required", bundle: .current))
    }

    @Test("Accessibility label title require")
    func accessibilityLabelTitleRequire() {
        #expect(String.accessibilityLabelTitleRequire == String(localized: "accessibility_label_title_require", bundle: .current))
    }

    @Test("Accessibility label counter")
    func accessibilityLabelCounter() {
        // GIVEN
        let expected = String(
            format: String(localized: "accessibility_label_counter", bundle: .current),
            3,
            10
        )

        // WHEN / THEN
        #expect(String.accessibilityLabelCounter(value: 3, limit: 10) == expected)
    }
}
