//
//  ProgressTrackerToken+TypographyTests.swift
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

struct ProgressTrackerTokenTypographyTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressTrackerToken.Typography {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Indicator should return body 2 highlight")
    func indicatorShouldReturnBody2Highlight() {
        #expect(self.token.indicator.font == self.theme.typography.body2Highlight.font)
    }

    @Test("Label should return expected font", arguments: [true, false])
    func labelShouldReturnExpectedFont(isSelected: Bool) {
        let typography = self.theme.typography
        let expected = isSelected ? typography.body2Highlight : typography.body2
        #expect(self.token.label(isSelected: isSelected).font == expected.font)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(self.token == ProgressTrackerToken.Typography(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(self.token != ProgressTrackerToken.Typography(theme: ThemeGeneratedMock.mocked2()))
    }
}
