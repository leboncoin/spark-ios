//
//  ProgressBarIndeterminateAnimatedData+TypeExtensionTests.swift
//  SparkComponentProgressBarTests
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentProgressBar

// MARK: - Tests

struct ProgressBarIndeterminateDataTypeTests {

    // MARK: - Properties

    private let trackWidth: CGFloat = 200
    private let indicatorMaxWidthRatio: CGFloat = 0.5

    // MARK: - Tests

    @Test("Init when ease in should center the indicator with the max width")
    func initWhenEaseInShouldCenterTheIndicatorWithTheMaxWidth() {
        // WHEN
        let data = ProgressBarIndeterminateAnimatedData(
            type: .easeIn,
            trackWidth: self.trackWidth,
            indicatorMaxWidthRatio: self.indicatorMaxWidthRatio
        )

        // THEN
        #expect(data == .init(leadingSpaceWidth: 50, indicatorWidth: 100))
    }

    @Test("Init when ease out should move the indicator to the trailing")
    func initWhenEaseOutShouldMoveTheIndicatorToTheTrailing() {
        // WHEN
        let data = ProgressBarIndeterminateAnimatedData(
            type: .easeOut,
            trackWidth: self.trackWidth,
            indicatorMaxWidthRatio: self.indicatorMaxWidthRatio
        )

        // THEN
        #expect(data == .init(leadingSpaceWidth: self.trackWidth, indicatorWidth: 0))
    }

    @Test(
        "Init when reset or nil should return zero values",
        arguments: [ProgressBarIndeterminateAnimationType.reset, nil] as [ProgressBarIndeterminateAnimationType?]
    )
    func initWhenResetOrNilShouldReturnZeroValues(type: ProgressBarIndeterminateAnimationType?) {
        // WHEN
        let data = ProgressBarIndeterminateAnimatedData(
            type: type,
            trackWidth: self.trackWidth,
            indicatorMaxWidthRatio: self.indicatorMaxWidthRatio
        )

        // THEN
        #expect(data == .init(leadingSpaceWidth: 0, indicatorWidth: 0))
    }
}
