//
//  SelectionCardToken+OpacityTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct SelectionCardTokenOpacityTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken.Opacity {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Value should return expected opacity", arguments: [true, false])
    func valueShouldReturnExpectedOpacity(isEnabled: Bool) {
        // GIVEN
        let expected = isEnabled ? self.theme.dims.none : self.theme.dims.dim3

        // WHEN
        let result = self.token.value(isEnabled: isEnabled)

        // THEN
        #expect(result == expected)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken.Opacity(theme: self.theme) == SelectionCardToken.Opacity(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken.Opacity(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken.Opacity(theme: self.theme) != other)
    }
}
