//
//  SelectionCardToken+TypographyTests.swift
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

struct SelectionCardTokenTypographyTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken.Typography {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Title should return headline2")
    func titleShouldReturnHeadline2() {
        #expect(self.token.title.font == self.theme.typography.headline2.font)
    }

    @Test("Description should return body1")
    func descriptionShouldReturnBody1() {
        #expect(self.token.description.font == self.theme.typography.body1.font)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken.Typography(theme: self.theme) == SelectionCardToken.Typography(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken.Typography(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken.Typography(theme: self.theme) != other)
    }
}
