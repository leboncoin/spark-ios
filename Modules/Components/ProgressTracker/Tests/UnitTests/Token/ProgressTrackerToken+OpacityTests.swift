//
//  ProgressTrackerToken+OpacityTests.swift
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

struct ProgressTrackerTokenOpacityTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressTrackerToken.Opacity {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Value should return expected opacity", arguments: [true, false])
    func valueShouldReturnExpectedOpacity(isDimmed: Bool) {
        let expected = isDimmed ? self.theme.dims.dim3 : self.theme.dims.none
        #expect(self.token.value(isDimmed: isDimmed) == expected)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(self.token == ProgressTrackerToken.Opacity(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(self.token != ProgressTrackerToken.Opacity(theme: ThemeGeneratedMock.mocked2()))
    }
}
