//
//  EnvironmentTheme+FormFieldTokenExtensionTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentFormField
@testable import SparkCommon
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

struct EnvironmentThemeFormFieldTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var environmentTheme: EnvironmentTheme {
        return .init(value: self.theme)
    }

    private var token: FormFieldToken {
        return self.theme.component.formField
    }

    // MARK: - Tests

    @Test("Colors should return FormField colors")
    func colorsShouldReturnFormFieldColors() {
        #expect(self.environmentTheme.colors == self.token.colors)
    }

    @Test("Typography should return FormField typography")
    func typographyShouldReturnFormFieldTypography() {
        #expect(self.environmentTheme.typography == self.token.typography)
    }

    @Test("Layout should return FormField layout")
    func layoutShouldReturnFormFieldLayout() {
        #expect(self.environmentTheme.layout == self.token.layout)
    }

    @Test("Opacity should return FormField opacity")
    func opacityShouldReturnFormFieldOpacity() {
        #expect(self.environmentTheme.opacity == self.token.opacity)
    }

    @Test("Size should return FormField size")
    func sizeShouldReturnFormFieldSize() {
        #expect(self.environmentTheme.size == self.token.size)
    }
}
