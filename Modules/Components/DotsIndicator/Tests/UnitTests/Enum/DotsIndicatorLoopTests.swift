//
//  DotsIndicatorLoopTests.swift
//  SparkComponentDotsIndicatorTests
//
//  Created by Robin Lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentDotsIndicator

// MARK: - Tests

struct DotsIndicatorLoopTests {

    @Test("All cases should contain stop, restart and reverse")
    func allCasesShouldContainStopRestartAndReverse() {
        #expect(DotsIndicatorLoop.allCases == [.stop, .restart, .reverse])
    }

    @Test("Default should return stop")
    func defaultShouldReturnStop() {
        #expect(DotsIndicatorLoop.default == .stop)
    }
}
