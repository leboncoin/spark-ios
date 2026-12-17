//
//  ProgressTrackerToken+ColorsTests.swift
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

struct ProgressTrackerTokenColorsTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ProgressTrackerToken.Colors {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Track should return outline")
    func trackShouldReturnOutline() {
        #expect(self.token.track.equals(self.theme.colors.base.outline))
    }

    @Test(
        "Indicator background when selected should return main color",
        arguments: ProgressTrackerIntent.allCases, ProgressTrackerVariant.allCases
    )
    func indicatorBackgroundWhenSelectedShouldReturnMainColor(
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant
    ) {
        for isPressed in [true, false] {
            let result = self.token.indicatorBackground(
                intent: intent,
                variant: variant,
                isSelected: true,
                isPressed: isPressed
            )
            #expect(result.equals(self.main(intent)))
        }
    }

    @Test(
        "Indicator background when pressed should return container pressed color",
        arguments: ProgressTrackerIntent.allCases, ProgressTrackerVariant.allCases
    )
    func indicatorBackgroundWhenPressedShouldReturnContainerPressedColor(
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant
    ) {
        let result = self.token.indicatorBackground(
            intent: intent,
            variant: variant,
            isSelected: false,
            isPressed: true
        )
        #expect(result.equals(self.containerPressed(intent)))
    }

    @Test(
        "Indicator background when enabled should return variant color",
        arguments: ProgressTrackerIntent.allCases, ProgressTrackerVariant.allCases
    )
    func indicatorBackgroundWhenEnabledShouldReturnVariantColor(
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant
    ) {
        let result = self.token.indicatorBackground(
            intent: intent,
            variant: variant,
            isSelected: false,
            isPressed: false
        )
        let expected: any ColorToken = switch variant {
        case .tinted: self.container(intent)
        case .outlined: ColorTokenDefault.clear
        }
        #expect(result.equals(expected))
    }

    @Test(
        "Indicator border with tinted should return background color",
        arguments: ProgressTrackerIntent.allCases, [true, false]
    )
    func indicatorBorderWithTintedShouldReturnBackgroundColor(intent: ProgressTrackerIntent, isSelected: Bool) {
        for isPressed in [true, false] {
            let result = self.token.indicatorBorder(
                intent: intent,
                variant: .tinted,
                isSelected: isSelected,
                isPressed: isPressed
            )
            let expected = self.token.indicatorBackground(
                intent: intent,
                variant: .tinted,
                isSelected: isSelected,
                isPressed: isPressed
            )
            #expect(result.equals(expected))
        }
    }

    @Test(
        "Indicator border with outlined should return main color",
        arguments: ProgressTrackerIntent.allCases, [true, false]
    )
    func indicatorBorderWithOutlinedShouldReturnMainColor(intent: ProgressTrackerIntent, isSelected: Bool) {
        for isPressed in [true, false] {
            let result = self.token.indicatorBorder(
                intent: intent,
                variant: .outlined,
                isSelected: isSelected,
                isPressed: isPressed
            )
            #expect(result.equals(self.main(intent)))
        }
    }

    @Test(
        "Indicator content when selected should return on main color",
        arguments: ProgressTrackerIntent.allCases, ProgressTrackerVariant.allCases
    )
    func indicatorContentWhenSelectedShouldReturnOnMainColor(
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant
    ) {
        for isPressed in [true, false] {
            let result = self.token.indicatorContent(
                intent: intent,
                variant: variant,
                isSelected: true,
                isPressed: isPressed
            )
            #expect(result.equals(self.onMain(intent)))
        }
    }

    @Test(
        "Indicator content when not selected should return variant color",
        arguments: ProgressTrackerIntent.allCases, ProgressTrackerVariant.allCases
    )
    func indicatorContentWhenNotSelectedShouldReturnVariantColor(
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant
    ) {
        let expected: any ColorToken = switch variant {
        case .tinted: self.onContainer(intent)
        case .outlined: self.main(intent)
        }

        for isPressed in [true, false] {
            let result = self.token.indicatorContent(
                intent: intent,
                variant: variant,
                isSelected: false,
                isPressed: isPressed
            )
            #expect(result.equals(expected))
        }
    }

    @Test("Label should return expected color", arguments: [true, false], [true, false])
    func labelShouldReturnExpectedColor(isEnabled: Bool, isUpcoming: Bool) {
        let onSurface = self.theme.colors.base.onSurface
        let expected: any ColorToken = if !isEnabled {
            onSurface.opacity(self.theme.dims.dim3)
        } else if isUpcoming {
            onSurface.opacity(self.theme.dims.dim1)
        } else {
            onSurface
        }

        #expect(self.token.label(isEnabled: isEnabled, isUpcoming: isUpcoming).equals(expected))
    }

    // MARK: - Equatable Tests

    @Test("Equatable with same theme should return true")
    func equatableWithSameThemeShouldReturnTrue() {
        #expect(self.token == ProgressTrackerToken.Colors(theme: self.theme))
    }

    @Test("Equatable with different theme should return false")
    func equatableWithDifferentThemeShouldReturnFalse() {
        #expect(self.token != ProgressTrackerToken.Colors(theme: ThemeGeneratedMock.mocked2()))
    }

    // MARK: - Expected Colors

    private func main(_ intent: ProgressTrackerIntent) -> any ColorToken {
        let colors = self.theme.colors
        return switch intent {
        case .neutral: colors.feedback.neutral
        case .success: colors.feedback.success
        default: colors.support.support
        }
    }

    private func onMain(_ intent: ProgressTrackerIntent) -> any ColorToken {
        let colors = self.theme.colors
        return switch intent {
        case .neutral: colors.feedback.onNeutral
        case .success: colors.feedback.onSuccess
        default: colors.support.onSupport
        }
    }

    private func container(_ intent: ProgressTrackerIntent) -> any ColorToken {
        let colors = self.theme.colors
        return switch intent {
        case .neutral: colors.feedback.neutralContainer
        case .success: colors.feedback.successContainer
        default: colors.support.supportContainer
        }
    }

    private func onContainer(_ intent: ProgressTrackerIntent) -> any ColorToken {
        let colors = self.theme.colors
        return switch intent {
        case .neutral: colors.feedback.onNeutralContainer
        case .success: colors.feedback.onSuccessContainer
        default: colors.support.onSupportContainer
        }
    }

    private func containerPressed(_ intent: ProgressTrackerIntent) -> any ColorToken {
        let states = self.theme.colors.states
        return switch intent {
        case .neutral: states.neutralContainerPressed
        case .success: states.successContainerPressed
        default: states.supportContainerPressed
        }
    }
}
