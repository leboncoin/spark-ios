//
//  ComponentToken+FormFieldExtensionTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentFormField
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

struct ComponentTokenFormFieldExtensionTests {

    // MARK: - Tests

    @Test("Form field should return token from theme")
    func formFieldShouldReturnTokenFromTheme() {
        let theme = ThemeGeneratedMock.mocked()
        #expect(theme.component.formField == FormFieldToken(theme: theme))
    }
}
