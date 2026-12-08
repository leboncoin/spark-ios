//
//  ProgressBarToken+ColorsTests.swift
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

struct ProgressBarTokenColorsTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressBarToken.Colors {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Track should return dimmed on background")
    func trackShouldReturnDimmedOnBackground() {
        let expected = self.theme.colors.base.onBackground.opacity(self.theme.dims.dim4)
        #expect(self.token.track.equals(expected))
    }

    @Test("Indicator should return expected color", arguments: ProgressBarIntent.allCases)
    func indicatorShouldReturnExpectedColor(intent: ProgressBarIntent) {
        // GIVEN
        let colors = self.theme.colors
        let expected: any ColorToken = switch intent {
        case .accent: colors.accent.accent
        case .alert: colors.feedback.alert
        case .danger: colors.feedback.error
        case .info: colors.feedback.info
        case .main: colors.main.main
        case .neutral: colors.feedback.neutral
        case .success: colors.feedback.success
        case .support: colors.support.support
        }

        // WHEN
        let result = self.token.indicator(intent: intent)

        // THEN
        #expect(result.equals(expected))
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(ProgressBarToken.Colors(theme: self.theme) == ProgressBarToken.Colors(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        let otherToken = ProgressBarToken.Colors(theme: ThemeGeneratedMock.mocked2())
        #expect(ProgressBarToken.Colors(theme: self.theme) != otherToken)
    }
}
