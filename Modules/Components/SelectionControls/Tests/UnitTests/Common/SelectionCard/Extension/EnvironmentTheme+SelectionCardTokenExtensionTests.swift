//
//  EnvironmentTheme+SelectionCardTokenExtensionTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 03/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentSelectionControls
@testable import SparkCommon
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

struct EnvironmentThemeSelectionCardTokenExtensionTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var environmentTheme: EnvironmentTheme {
        return .init(value: self.theme)
    }

    private var token: SelectionCardToken {
        return self.theme.component.selectionCard
    }

    // MARK: - Tests

    @Test("Animation should return selection card animation")
    func animationShouldReturnSelectionCardAnimation() {
        #expect(self.environmentTheme.selectionCardAnimation == self.token.animation)
    }

    @Test("Border should return selection card border")
    func borderShouldReturnSelectionCardBorder() {
        #expect(self.environmentTheme.selectionCardBorder == self.token.border)
    }

    @Test("Colors should return selection card colors")
    func colorsShouldReturnSelectionCardColors() {
        #expect(self.environmentTheme.selectionCardColors == self.token.colors)
    }

    @Test("Layout should return selection card layout")
    func layoutShouldReturnSelectionCardLayout() {
        #expect(self.environmentTheme.selectionCardLayout == self.token.layout)
    }

    @Test("Opacity should return selection card opacity")
    func opacityShouldReturnSelectionCardOpacity() {
        #expect(self.environmentTheme.selectionCardOpacity == self.token.opacity)
    }

    @Test("Scale effect should return selection card scale effect")
    func scaleEffectShouldReturnSelectionCardScaleEffect() {
        #expect(self.environmentTheme.selectionCardScaleEffect == self.token.scaleEffect)
    }

    @Test("Typography should return selection card typography")
    func typographyShouldReturnSelectionCardTypography() {
        #expect(self.environmentTheme.selectionCardTypography == self.token.typography)
    }
}
