//
//  ProgressTrackerTokenTests.swift
//  SparkComponentProgressTrackerUnitTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressTracker
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

struct ProgressTrackerTokenTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Init should set all categories")
    func initShouldSetAllCategories() {
        // GIVEN / WHEN
        let token = ProgressTrackerToken(theme: self.theme)

        // THEN
        #expect(token.border == .init(theme: self.theme))
        #expect(token.colors == .init(theme: self.theme))
        #expect(token.layout == .init(theme: self.theme))
        #expect(token.opacity == .init(theme: self.theme))
        #expect(token.typography == .init(theme: self.theme))
        #expect(token.size == .init())
    }

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(ProgressTrackerToken(theme: self.theme) == ProgressTrackerToken(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(ProgressTrackerToken(theme: self.theme) != ProgressTrackerToken(theme: ThemeGeneratedMock.mocked2()))
    }
}
