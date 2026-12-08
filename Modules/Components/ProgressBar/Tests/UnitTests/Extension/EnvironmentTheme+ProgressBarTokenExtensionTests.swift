//
//  EnvironmentTheme+ProgressBarTokenExtensionTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar
@testable import SparkCommon
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct EnvironmentThemeProgressBarTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var environmentTheme: EnvironmentTheme {
        return .init(value: self.theme)
    }

    private var token: ProgressBarToken {
        return self.theme.component.progressBar
    }

    // MARK: - Tests

    @Test("Border should return ProgressBar border")
    func borderShouldReturnProgressBarBorder() {
        #expect(self.environmentTheme.border == self.token.border)
    }

    @Test("Colors should return ProgressBar colors")
    func colorsShouldReturnProgressBarColors() {
        #expect(self.environmentTheme.colors == self.token.colors)
    }

    @Test("Opacity should return ProgressBar opacity")
    func opacityShouldReturnProgressBarOpacity() {
        #expect(self.environmentTheme.opacity == self.token.opacity)
    }

    @Test("Size should return ProgressBar size")
    func sizeShouldReturnProgressBarSize() {
        #expect(self.environmentTheme.size == self.token.size)
    }

    @Test("Animation should return ProgressBar animation")
    func animationShouldReturnProgressBarAnimation() {
        #expect(self.environmentTheme.animation == self.token.animation)
    }
}
