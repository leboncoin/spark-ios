//
//  ProgressBarTokenTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct ProgressBarTokenTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Init should set all categories")
    func initShouldSetAllCategories() {
        // GIVEN / WHEN
        let token = ProgressBarToken(theme: self.theme)

        // THEN
        #expect(token.border == .init(theme: self.theme))
        #expect(token.colors == .init(theme: self.theme))
        #expect(token.opacity == .init())
        #expect(token.size == .init())
        #expect(token.animation == .init())
    }

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(ProgressBarToken(theme: self.theme) == ProgressBarToken(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(ProgressBarToken(theme: self.theme) != ProgressBarToken(theme: ThemeGeneratedMock.mocked2()))
    }
}
