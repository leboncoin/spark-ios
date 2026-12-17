//
//  FormFieldToken+OpacityTests.swift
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

struct FormFieldTokenOpacityTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: FormFieldToken.Opacity {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Text should return none when enabled")
    func textShouldReturnNoneWhenEnabled() {
        #expect(self.token.text(isEnabled: true) == self.theme.dims.none)
    }

    @Test("Text should return dim3 when disabled")
    func textShouldReturnDim3WhenDisabled() {
        #expect(self.token.text(isEnabled: false) == self.theme.dims.dim3)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(FormFieldToken.Opacity(theme: self.theme) == FormFieldToken.Opacity(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        let otherToken = FormFieldToken.Opacity(theme: ThemeGeneratedMock.mocked2())
        #expect(FormFieldToken.Opacity(theme: self.theme) != otherToken)
    }
}
