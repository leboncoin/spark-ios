//
//  FormFieldToken+LayoutTests.swift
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

struct FormFieldTokenLayoutTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Spacing should return spacing small")
    func spacingShouldReturnSpacingSmall() {
        #expect(FormFieldToken.Layout(theme: self.theme).spacing == self.theme.layout.spacing.small)
    }

    @Test("Title spacing should return spacing medium")
    func titleSpacingShouldReturnSpacingMedium() {
        #expect(FormFieldToken.Layout(theme: self.theme).titleSpacing == self.theme.layout.spacing.medium)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(FormFieldToken.Layout(theme: self.theme) == FormFieldToken.Layout(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(FormFieldToken.Layout(theme: self.theme) != FormFieldToken.Layout(theme: ThemeGeneratedMock.mocked2()))
    }
}
