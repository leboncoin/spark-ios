//
//  ComponentToken+SelectionCardExtensionTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct ComponentTokenSelectionCardExtensionTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Selection card should return token from theme")
    func selectionCardShouldReturnTokenFromTheme() {
        // GIVEN
        let componentToken = ComponentToken(theme: self.theme)

        // WHEN
        let token = componentToken.selectionCard

        // THEN
        #expect(token == SelectionCardToken(theme: self.theme))
    }

    @Test("Selection card from theme component should return token from theme")
    func selectionCardFromThemeComponentShouldReturnTokenFromTheme() {
        // GIVEN / WHEN
        let token = self.theme.component.selectionCard

        // THEN
        #expect(token == SelectionCardToken(theme: self.theme))
    }

    @Test("Selection card with different theme should not return token from theme")
    func selectionCardWithDifferentThemeShouldNotReturnTokenFromTheme() {
        // GIVEN
        let componentToken = ComponentToken(theme: ThemeGeneratedMock.mocked2())

        // WHEN
        let token = componentToken.selectionCard

        // THEN
        #expect(token != SelectionCardToken(theme: self.theme))
    }
}
