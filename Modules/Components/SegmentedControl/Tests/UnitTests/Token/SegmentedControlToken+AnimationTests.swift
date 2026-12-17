//
//  SegmentedControlToken+AnimationTests.swift
//  SparkComponentSegmentedControlTests
//
//  Created by Robin Lemaire on 25/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
@testable import SparkComponentSegmentedControl

// MARK: - Tests

struct SegmentedControlTokenAnimationTests {

    // MARK: - Properties

    private let token = SegmentedControlToken.Animation()

    // MARK: - Tests

    @Test("pressed duration should return 0.15")
    func pressedDurationShouldReturnValue() {
        #expect(self.token.pressedDuration == 0.15)
    }

    @Test("pressed should return easeInOut with pressed duration")
    func pressedShouldReturnEaseInOut() {
        #expect(self.token.pressed == .easeInOut(duration: 0.15))
    }

    @Test("selection response should return 0.3")
    func selectionResponseShouldReturnValue() {
        #expect(self.token.selectionResponse == 0.3)
    }

    @Test("selection damping fraction should return 0.85")
    func selectionDampingFractionShouldReturnValue() {
        #expect(self.token.selectionDampingFraction == 0.85)
    }

    @Test("selection should return spring")
    func selectionShouldReturnSpring() {
        #expect(self.token.selection == .spring(response: 0.3, dampingFraction: 0.85))
    }

    @Test("reduced motion selection duration should return 0.15")
    func reducedMotionSelectionDurationShouldReturnValue() {
        #expect(self.token.reducedMotionSelectionDuration == 0.15)
    }

    @Test("reduced motion selection should return easeInOut")
    func reducedMotionSelectionShouldReturnEaseInOut() {
        #expect(self.token.reducedMotionSelection == .easeInOut(duration: 0.15))
    }

    @Test("selection(isReduceMotionEnabled:) should return the matching animation", arguments: [true, false])
    func selectionIsReduceMotionEnabledShouldReturnAnimation(isReduceMotionEnabled: Bool) {
        let expected: Animation = isReduceMotionEnabled ? .easeInOut(duration: 0.15) : .spring(response: 0.3, dampingFraction: 0.85)
        #expect(self.token.selection(isReduceMotionEnabled: isReduceMotionEnabled) == expected)
    }

    @Test("drag should return interactive spring")
    func dragShouldReturnInteractiveSpring() {
        #expect(self.token.drag == .interactiveSpring(response: 0.25, dampingFraction: 0.86))
    }

    // MARK: - Equatable Tests

    @Test("Equatable should return true")
    func equatableShouldReturnTrue() {
        #expect(SegmentedControlToken.Animation() == SegmentedControlToken.Animation())
    }
}
