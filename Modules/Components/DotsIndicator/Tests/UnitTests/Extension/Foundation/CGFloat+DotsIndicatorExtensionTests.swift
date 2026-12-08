//
//  CGFloat+DotsIndicatorExtensionTests.swift
//  SparkComponentDotsIndicatorTests
//
//  Created by Robin Lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import CoreGraphics
import Testing
@testable import SparkComponentDotsIndicator

// MARK: - Tests

struct CGFloatDotsIndicatorExtensionTests {

    @Test("Wrapped position should return expected position", arguments: [
        (CGFloat(0), 5, CGFloat(0)), (2.5, 5, 2.5), (5, 5, 0), (7.25, 5, 2.25), (-0.5, 5, 4.5), (3, 0, 0),
        (.infinity, 5, 0), (.nan, 5, 0)
    ])
    func wrappedPositionShouldReturnExpectedPosition(position: CGFloat, numberOfPages: Int, expected: CGFloat) {
        #expect(position.wrappedDotsIndicatorPosition(numberOfPages: numberOfPages) == expected)
    }

    @Test("Page should return expected page", arguments: [
        (CGFloat(0), 0), (2.4, 2), (2.6, 3), (4.6, 0), (-0.3, 0), (-1, 4)
    ])
    func pageShouldReturnExpectedPage(position: CGFloat, expected: Int) {
        #expect(position.dotsIndicatorPage(numberOfPages: 5) == expected)
    }

    @Test("Page with no page should return 0")
    func pageWithNoPageShouldReturn0() {
        #expect(CGFloat(2).dotsIndicatorPage(numberOfPages: 0) == 0)
    }

    @Test("Progress should return expected progress", arguments: [
        (CGFloat(2), 2, CGFloat(1)), (2, 3, 0), (2.25, 2, 0.75), (2.25, 3, 0.25), (2.25, 0, 0),
        (4.75, 4, 0.25), (4.75, 0, 0.75), (-0.25, 0, 0.75), (-0.25, 4, 0.25)
    ])
    func progressShouldReturnExpectedProgress(position: CGFloat, index: Int, expected: CGFloat) {
        #expect(position.dotsIndicatorProgress(index: index, numberOfPages: 5) == expected)
    }

    @Test("Progress with one page or less should return 1", arguments: [0, 1])
    func progressWithOnePageOrLessShouldReturn1(numberOfPages: Int) {
        #expect(CGFloat(0.5).dotsIndicatorProgress(index: 0, numberOfPages: numberOfPages) == 1)
    }
}
