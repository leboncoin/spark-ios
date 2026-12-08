//
//  ProgressBarToken+BorderTests.swift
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

struct ProgressBarTokenBorderTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressBarToken.Border {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Radius when rounded should return radius full")
    func radiusWhenRoundedShouldReturnRadiusFull() {
        #expect(self.token.radius(shape: .rounded) == self.theme.border.radius.full)
    }

    @Test("Radius when square should return zero")
    func radiusWhenSquareShouldReturnZero() {
        #expect(self.token.radius(shape: .square) == .zero)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(ProgressBarToken.Border(theme: self.theme) == ProgressBarToken.Border(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        let otherToken = ProgressBarToken.Border(theme: ThemeGeneratedMock.mocked2())
        #expect(ProgressBarToken.Border(theme: self.theme) != otherToken)
    }
}
