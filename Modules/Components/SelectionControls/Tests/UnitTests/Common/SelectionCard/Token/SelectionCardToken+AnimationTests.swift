//
//  SelectionCardToken+AnimationTests.swift
//  SparkComponentSelectionControlsTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
@testable import SparkComponentSelectionControls

// MARK: - Tests

struct SelectionCardTokenAnimationTests {

    // MARK: - Properties

    private let token = SelectionCardToken.Animation()

    // MARK: - Tests

    @Test("Selection duration should return 150ms")
    func selectionDurationShouldReturn150ms() {
        #expect(self.token.selectionDuration == 0.15)
    }

    @Test("Selection should return ease in out with selection duration")
    func selectionShouldReturnEaseInOutWithSelectionDuration() {
        #expect(self.token.selection == .easeInOut(duration: 0.15))
    }

    // MARK: - Equatable Tests

    @Test("Equatable should return true")
    func equatableShouldReturnTrue() {
        #expect(SelectionCardToken.Animation() == SelectionCardToken.Animation())
    }
}
