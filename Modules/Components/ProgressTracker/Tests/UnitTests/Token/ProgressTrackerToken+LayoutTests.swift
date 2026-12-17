//
//  ProgressTrackerToken+LayoutTests.swift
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

struct ProgressTrackerTokenLayoutTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressTrackerToken.Layout {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Track spacing should return spacing small")
    func trackSpacingShouldReturnSpacingSmall() {
        #expect(self.token.trackSpacing == self.theme.layout.spacing.small)
    }

    @Test("Label spacing should return spacing medium")
    func labelSpacingShouldReturnSpacingMedium() {
        #expect(self.token.labelSpacing == self.theme.layout.spacing.medium)
    }

    @Test("Label min spacing should return spacing medium")
    func labelMinSpacingShouldReturnSpacingMedium() {
        #expect(self.token.labelMinSpacing == self.theme.layout.spacing.medium)
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(self.token == ProgressTrackerToken.Layout(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(self.token != ProgressTrackerToken.Layout(theme: ThemeGeneratedMock.mocked2()))
    }
}
