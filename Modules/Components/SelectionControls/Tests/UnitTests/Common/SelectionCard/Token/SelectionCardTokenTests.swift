//
//  SelectionCardTokenTests.swift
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

struct SelectionCardTokenTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: SelectionCardToken {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Init should set all categories")
    func initShouldSetAllCategories() {
        // GIVEN / WHEN
        let token = self.token

        // THEN
        #expect(token.border == .init(theme: self.theme))
        #expect(token.colors == .init(theme: self.theme))
        #expect(token.layout == .init(theme: self.theme))
        #expect(token.opacity == .init(theme: self.theme))
        #expect(token.typography == .init(theme: self.theme))
        #expect(token.scaleEffect == .init())
        #expect(token.animation == .init())
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(SelectionCardToken(theme: self.theme) == SelectionCardToken(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        // GIVEN
        let other = SelectionCardToken(theme: ThemeGeneratedMock.mocked2())

        // THEN
        #expect(SelectionCardToken(theme: self.theme) != other)
    }
}
