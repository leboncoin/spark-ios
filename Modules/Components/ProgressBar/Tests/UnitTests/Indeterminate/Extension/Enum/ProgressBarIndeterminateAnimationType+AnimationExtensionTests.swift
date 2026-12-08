//
//  ProgressBarIndeterminateAnimationType+AnimationExtensionTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar
import SwiftUI

// MARK: - Tests

struct ProgressBarIndeterminateTypeTests {

    // MARK: - Tests

    @Test("Init when animated should return ease in")
    func initWhenAnimatedShouldReturnEaseIn() {
        #expect(ProgressBarIndeterminateAnimationType(isAnimated: true) == .easeIn)
    }

    @Test("Init when not animated should return nil")
    func initWhenNotAnimatedShouldReturnNil() {
        #expect(ProgressBarIndeterminateAnimationType(isAnimated: false) == nil)
    }

    @Test(
        "Next type should return expected type",
        arguments: [
            (ProgressBarIndeterminateAnimationType.easeIn, ProgressBarIndeterminateAnimationType.easeOut),
            (.easeOut, .reset),
            (.reset, .easeIn)
        ]
    )
    func nextTypeShouldReturnExpectedType(
        type: ProgressBarIndeterminateAnimationType,
        expectedType: ProgressBarIndeterminateAnimationType
    ) {
        #expect(type.nextType == expectedType)
    }

    @Test("Animation when ease in should return ease in animation")
    func animationWhenEaseInShouldReturnEaseInAnimation() {
        #expect(ProgressBarIndeterminateAnimationType.easeIn.animation(duration: 0.4) == .easeIn(duration: 0.4))
    }

    @Test("Animation when ease out should return ease out animation")
    func animationWhenEaseOutShouldReturnEaseOutAnimation() {
        #expect(ProgressBarIndeterminateAnimationType.easeOut.animation(duration: 0.4) == .easeOut(duration: 0.4))
    }

    @Test("Animation when reset should return nil")
    func animationWhenResetShouldReturnNil() {
        #expect(ProgressBarIndeterminateAnimationType.reset.animation(duration: 0.4) == nil)
    }
}
