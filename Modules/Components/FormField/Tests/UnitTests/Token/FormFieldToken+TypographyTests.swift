//
//  FormFieldToken+TypographyTests.swift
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

struct FormFieldTokenTypographyTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: FormFieldToken.Typography {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Title should return body1 highlight")
    func titleShouldReturnBody1Highlight() {
        #expect(self.token.title.equals(self.theme.typography.body1Highlight))
    }

    @Test("Description should return body2")
    func descriptionShouldReturnBody2() {
        #expect(self.token.description.equals(self.theme.typography.body2))
    }

    @Test("Required should return caption")
    func requiredShouldReturnCaption() {
        #expect(self.token.required.equals(self.theme.typography.caption))
    }

    @Test("Clear button should return body2")
    func clearButtonShouldReturnBody2() {
        #expect(self.token.clearButton.equals(self.theme.typography.body2))
    }

    @Test("Helper should return caption")
    func helperShouldReturnCaption() {
        #expect(self.token.helper.equals(self.theme.typography.caption))
    }

    @Test("Counter should return caption")
    func counterShouldReturnCaption() {
        #expect(self.token.counter.equals(self.theme.typography.caption))
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(FormFieldToken.Typography(theme: self.theme) == FormFieldToken.Typography(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        let otherToken = FormFieldToken.Typography(theme: ThemeGeneratedMock.mocked2())
        #expect(FormFieldToken.Typography(theme: self.theme) != otherToken)
    }
}
