//
//  FormFieldRequiredStyleTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentFormField

struct FormFieldRequiredStyleTests {

    // MARK: - Tests

    @Test("All cases should return all styles")
    func allCasesShouldReturnAllStyles() {
        #expect(FormFieldRequiredStyle.allCases == [.asterisk, .text])
    }

    @Test("Default should return asterisk")
    func defaultShouldReturnAsterisk() {
        #expect(FormFieldRequiredStyle.default == .asterisk)
    }

    @Test("Text should return asterisk for asterisk style")
    func textShouldReturnAsteriskForAsteriskStyle() {
        #expect(FormFieldRequiredStyle.asterisk.text == "*")
    }

    @Test("Text should return localized required for text style")
    func textShouldReturnLocalizedRequiredForTextStyle() {
        #expect(FormFieldRequiredStyle.text.text == .required)
    }
}
