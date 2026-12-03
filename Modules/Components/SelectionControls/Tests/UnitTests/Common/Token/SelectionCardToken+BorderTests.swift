//
//  SelectionCardToken+BorderTests.swift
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

struct SelectionCardTokenBorderTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken.Border {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Container radius should return radius medium")
    func containerRadiusShouldReturnRadiusMedium() {
        #expect(self.token.containerRadius == self.theme.border.radius.medium)
    }

    @Test("Container width should return expected value", arguments: [true, false])
    func containerWidthShouldReturnExpectedValue(isSelected: Bool) {
        // GIVEN
        let expected = isSelected ? self.theme.border.width.medium : self.theme.border.width.small

        // WHEN
        let result = self.token.containerWidth(isSelected: isSelected)

        // THEN
        #expect(result == expected)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken.Border(theme: self.theme) == SelectionCardToken.Border(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken.Border(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken.Border(theme: self.theme) != other)
    }
}
