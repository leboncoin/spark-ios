//
//  FormFieldToken+ColorsTests.swift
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

struct FormFieldTokenColorsTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: FormFieldToken.Colors {
        return .init(theme: self.theme)
    }

    private var dimmedOnSurface: any ColorToken {
        return self.theme.colors.base.onSurface.opacity(self.theme.dims.dim1)
    }

    // MARK: - Tests

    @Test("Title should return on surface")
    func titleShouldReturnOnSurface() {
        #expect(self.token.title.equals(self.theme.colors.base.onSurface))
    }

    @Test("Required should return dimmed on surface")
    func requiredShouldReturnDimmedOnSurface() {
        #expect(self.token.required.equals(self.dimmedOnSurface))
    }

    @Test("Clear button should return on neutral container")
    func clearButtonShouldReturnOnNeutralContainer() {
        #expect(self.token.clearButton.equals(self.theme.colors.feedback.onNeutralContainer))
    }

    @Test("Description should return dimmed on surface")
    func descriptionShouldReturnDimmedOnSurface() {
        #expect(self.token.description.equals(self.dimmedOnSurface))
    }

    @Test("Counter should return dimmed on surface")
    func counterShouldReturnDimmedOnSurface() {
        #expect(self.token.counter.equals(self.dimmedOnSurface))
    }

    @Test("Helper should return expected color", arguments: FormFieldState.allCases)
    func helperShouldReturnExpectedColor(state: FormFieldState) {
        // GIVEN
        let expected: any ColorToken = switch state {
        case .default, .info, .success, .alert: self.dimmedOnSurface
        case .error: self.theme.colors.feedback.error
        }

        // WHEN
        let result = self.token.helper(state: state)

        // THEN
        #expect(result.equals(expected))
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(FormFieldToken.Colors(theme: self.theme) == FormFieldToken.Colors(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(FormFieldToken.Colors(theme: self.theme) != FormFieldToken.Colors(theme: ThemeGeneratedMock.mocked2()))
    }
}
