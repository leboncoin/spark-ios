//
//  FormFieldAccessibilityIdentifierTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField

struct FormFieldAccessibilityIdentifierTests {

    // MARK: - Tests

    @Test("Identifiers should return expected values")
    func identifiersShouldReturnExpectedValues() {
        #expect(FormFieldAccessibilityIdentifier.formField == "spark-formfield")
        #expect(FormFieldAccessibilityIdentifier.formFieldTitle == "spark-formfield-title")
        #expect(FormFieldAccessibilityIdentifier.formFieldClearButton == "spark-formfield-clear-button")
        #expect(FormFieldAccessibilityIdentifier.formFieldDescription == "spark-formfield-description")
        #expect(FormFieldAccessibilityIdentifier.formFieldHelperImage == "spark-formfield-helper-image")
        #expect(FormFieldAccessibilityIdentifier.formFieldHelperMessage == "spark-formfield-helper-message")
        #expect(
            FormFieldAccessibilityIdentifier.formFieldSecondaryHelperMessage ==
            "spark-formfield-secondary-helper-message"
        )
        #expect(FormFieldAccessibilityIdentifier.formFieldCounter == "spark-formfield-counter")
    }
}
