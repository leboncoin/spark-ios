//
//  ChipToken+ColorsOutlinedTests.swift
//  SparkComponentChipTests
//
//  Created by robin.lemaire on 27/10/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentChip
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

// swiftlint:disable type_body_length
struct ChipTokenColorsOutlinedTests {

    // MARK: - Properties

    private let theme = ThemeGeneratedMock.mocked()

    private var token: ChipToken.Colors {
        return .init(theme: self.theme)
    }

    // MARK: - Tests

    @Test("Colors with deprecated accent intent should return support colors")
    func colorsWithAccentIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .accent,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with deprecated alert intent should return support colors")
    func colorsWithAlertIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .alert,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with deprecated danger intent should return support colors")
    func colorsWithDangerIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .danger,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with deprecated info intent should return support colors")
    func colorsWithInfoIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .info,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with deprecated main intent should return support colors")
    func colorsWithMainIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .main,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with neutral intent should return expected colors")
    func colorsWithNeutralIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .neutral,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.feedback.onNeutralContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.feedback.neutralContainer,
                border: self.theme.colors.feedback.neutral,
                content: self.theme.colors.feedback.neutral,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.feedback.neutral.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.feedback.onNeutralContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with deprecated success intent should return support colors")
    func colorsWithSuccessIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .success,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with support intent should return expected colors")
    func colorsWithSupportIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .support,
            default: .init(
                background: ColorTokenDefault.clear,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.support.supportContainer,
                border: self.theme.colors.support.support,
                content: self.theme.colors.support.support,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.support.support.opacity(self.theme.dims.dim5),
                border: self.theme.colors.base.outline,
                content: self.theme.colors.support.onSupportContainer,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    @Test("Colors with surface intent should return expected colors")
    func colorsWithSurfaceIntentShouldReturnExpectedColors() {
        self.expectColors(
            intent: .surface,
            default: .init(
                background: self.theme.colors.base.surface,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.base.onSurface,
                extraContent: self.theme.colors.feedback.neutral
            ),
            selected: .init(
                background: self.theme.colors.states.surfacePressed,
                border: self.theme.colors.base.outlineHigh,
                content: self.theme.colors.base.onSurface,
                extraContent: self.theme.colors.feedback.neutral
            ),
            pressed: .init(
                background: self.theme.colors.states.surfacePressed,
                border: self.theme.colors.base.outline,
                content: self.theme.colors.base.onSurface,
                extraContent: self.theme.colors.feedback.neutral
            )
        )
    }

    // MARK: - Utils

    private struct ExpectedColors {
        let background: any ColorToken
        let border: any ColorToken
        let content: any ColorToken
        let extraContent: any ColorToken
    }

    private func expectColors(
        intent: ChipIntent,
        default defaultColors: ExpectedColors,
        selected selectedColors: ExpectedColors,
        pressed pressedColors: ExpectedColors,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let states: [(isSelected: Bool, isPressed: Bool)] = [
            (false, false),
            (true, false),
            (false, true),
            (true, true)
        ]

        for state in states {
            let expected = switch (state.isSelected, state.isPressed) {
            case (_, true): pressedColors
            case (true, false): selectedColors
            case (false, false): defaultColors
            }

            let background = self.token.background(
                intent: intent,
                variant: .outlined,
                isSelected: state.isSelected,
                isPressed: state.isPressed
            )
            let border = self.token.border(
                intent: intent,
                variant: .outlined,
                isSelected: state.isSelected,
                isPressed: state.isPressed
            )
            let content = self.token.content(
                intent: intent,
                variant: .outlined,
                isSelected: state.isSelected,
                isPressed: state.isPressed
            )

            let extraContent = self.token.extraContent(
                intent: intent,
                variant: .outlined,
                isSelected: state.isSelected,
                isPressed: state.isPressed
            )

            let comment: Comment = "isSelected: \(state.isSelected), isPressed: \(state.isPressed)"
            #expect(background.equals(expected.background), comment, sourceLocation: sourceLocation)
            #expect(border.equals(expected.border), comment, sourceLocation: sourceLocation)
            #expect(content.equals(expected.content), comment, sourceLocation: sourceLocation)
            #expect(extraContent.equals(expected.extraContent), comment, sourceLocation: sourceLocation)
        }
    }
}
