//
//  FormFieldTokenTests.swift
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

struct FormFieldTokenTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Init should set all categories from theme")
    func initShouldSetAllCategoriesFromTheme() {
        let token = FormFieldToken(theme: self.theme)

        #expect(token.colors == FormFieldToken.Colors(theme: self.theme))
        #expect(token.typography == FormFieldToken.Typography(theme: self.theme))
        #expect(token.layout == FormFieldToken.Layout(theme: self.theme))
        #expect(token.opacity == FormFieldToken.Opacity(theme: self.theme))
        #expect(token.size == FormFieldToken.Size())
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(FormFieldToken(theme: self.theme) == FormFieldToken(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(FormFieldToken(theme: self.theme) != FormFieldToken(theme: ThemeGeneratedMock.mocked2()))
    }
}
