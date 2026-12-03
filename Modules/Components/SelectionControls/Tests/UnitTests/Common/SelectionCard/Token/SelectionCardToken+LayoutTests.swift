//
//  SelectionCardToken+LayoutTests.swift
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

struct SelectionCardTokenLayoutTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken.Layout {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Padding should return spacing large")
    func paddingShouldReturnSpacingLarge() {
        #expect(self.token.padding == self.theme.layout.spacing.large)
    }

    @Test("Spacing should return spacing large")
    func spacingShouldReturnSpacingLarge() {
        #expect(self.token.spacing == self.theme.layout.spacing.large)
    }

    @Test("Content spacing should return spacing small")
    func contentSpacingShouldReturnSpacingSmall() {
        #expect(self.token.contentSpacing == self.theme.layout.spacing.small)
    }

    @Test("Group spacing should return spacing large")
    func groupSpacingShouldReturnSpacingLarge() {
        #expect(self.token.groupSpacing == self.theme.layout.spacing.large)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken.Layout(theme: self.theme) == SelectionCardToken.Layout(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken.Layout(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken.Layout(theme: self.theme) != other)
    }
}
