//
//  EnvironmentTheme+ChipTokenExtensionTests.swift
//  SparkComponentChipTests
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentChip
@testable import SparkCommon
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct EnvironmentThemeChipTokenExtensionTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var environmentTheme: EnvironmentTheme {
        return .init(value: self.theme)
    }

    private var token: ChipToken {
        return self.theme.component.chip
    }

    // MARK: - Tests

    @Test("Alignment should return chip alignment")
    func alignmentShouldReturnChipAlignment() {
        #expect(self.environmentTheme.alignment == self.token.alignment)
    }

    @Test("Animation should return chip animation")
    func animationShouldReturnChipAnimation() {
        #expect(self.environmentTheme.animation == self.token.animation)
    }

    @Test("Border should return chip border")
    func borderShouldReturnChipBorder() {
        #expect(self.environmentTheme.border == self.token.border)
    }

    @Test("Colors should return chip colors")
    func colorsShouldReturnChipColors() {
        #expect(self.environmentTheme.colors == self.token.colors)
    }

    @Test("Layout should return chip layout")
    func layoutShouldReturnChipLayout() {
        #expect(self.environmentTheme.layout == self.token.layout)
    }

    @Test("Opacity should return chip opacity")
    func opacityShouldReturnChipOpacity() {
        #expect(self.environmentTheme.opacity == self.token.opacity)
    }

    @Test("Scale effect should return chip scale effect")
    func scaleEffectShouldReturnChipScaleEffect() {
        #expect(self.environmentTheme.scaleEffect == self.token.scaleEffect)
    }

    @Test("Size should return chip size")
    func sizeShouldReturnChipSize() {
        #expect(self.environmentTheme.size == self.token.size)
    }

    @Test("Typography should return chip typography")
    func typographyShouldReturnChipTypography() {
        #expect(self.environmentTheme.typography == self.token.typography)
    }
}
