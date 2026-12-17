//
//  ProgressTrackerToken+BorderTests.swift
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

struct ProgressTrackerTokenBorderTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressTrackerToken.Border {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Width should return border width small")
    func widthShouldReturnBorderWidthSmall() {
        #expect(self.token.width == self.theme.border.width.small)
    }

    @Test("Radius should return border radius full")
    func radiusShouldReturnBorderRadiusFull() {
        #expect(self.token.radius == self.theme.border.radius.full)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(self.token == ProgressTrackerToken.Border(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(self.token != ProgressTrackerToken.Border(theme: ThemeGeneratedMock.mocked2()))
    }
}
