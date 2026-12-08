//
//  ComponentToken+ProgressBarExtensionTests.swift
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

struct ComponentTokenProgressBarExtensionTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("ProgressBar should return token from theme")
    func progressBarShouldReturnTokenFromTheme() {
        #expect(ComponentToken(theme: self.theme).progressBar == ProgressBarToken(theme: self.theme))
    }

    @Test("ProgressBar from theme component should return token from theme")
    func progressBarFromThemeComponentShouldReturnTokenFromTheme() {
        #expect(self.theme.component.progressBar == ProgressBarToken(theme: self.theme))
    }

    @Test("ProgressBar with different theme should not return token from theme")
    func progressBarWithDifferentThemeShouldNotReturnTokenFromTheme() {
        #expect(ComponentToken(theme: ThemeGeneratedMock.mocked2()).progressBar != ProgressBarToken(theme: self.theme))
    }
}
