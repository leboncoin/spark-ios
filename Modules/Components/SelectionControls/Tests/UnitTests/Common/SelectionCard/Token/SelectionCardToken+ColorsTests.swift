//
//  SelectionCardToken+ColorsTests.swift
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

struct SelectionCardTokenColorsTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken.Colors {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Title should return on surface")
    func titleShouldReturnOnSurface() {
        #expect(self.token.title.equals(self.theme.colors.base.onSurface))
    }

    @Test("Description should return on surface")
    func descriptionShouldReturnOnSurface() {
        #expect(self.token.description.equals(self.theme.colors.base.onSurface))
    }

    @Test("Container background should return expected color", arguments: [true, false])
    func containerBackgroundShouldReturnExpectedColor(isPressed: Bool) {
        // GIVEN
        let expected = isPressed ? self.theme.colors.states.surfacePressed : self.theme.colors.base.surface

        // WHEN
        let result = self.token.containerBackground(isPressed: isPressed)

        // THEN
        #expect(result.equals(expected))
    }

    @Test("Container border with support intent should return expected color", arguments: [true, false])
    func containerBorderWithSupportIntentShouldReturnExpectedColor(isSelected: Bool) {
        // GIVEN
        let expected = isSelected ? self.theme.colors.support.support : self.theme.colors.base.outline

        // WHEN
        let result = self.token.containerBorder(intent: .support, isSelected: isSelected)

        // THEN
        #expect(result.equals(expected))
    }

    @Test("Container border with error intent should return error", arguments: [true, false])
    func containerBorderWithErrorIntentShouldReturnError(isSelected: Bool) {
        // GIVEN
        let expected = self.theme.colors.feedback.error

        // WHEN
        let result = self.token.containerBorder(intent: .error, isSelected: isSelected)

        // THEN
        #expect(result.equals(expected))
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken.Colors(theme: self.theme) == SelectionCardToken.Colors(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken.Colors(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken.Colors(theme: self.theme) != other)
    }
}
