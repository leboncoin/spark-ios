//
//  SegmentedControlIndicatorTests.swift
//  SparkComponentSegmentedControlTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentSegmentedControl
import Foundation
import Testing

// MARK: - Tests

struct SegmentedControlIndicatorTests {

    // MARK: - Properties

    /// 2 rows: [0, 1, 2] (y 0...40) and [3, 4] (y 50...90), items of 100 x 40.
    private let rows: [[AnyHashable]] = [[0, 1, 2], [3, 4]]
    private let frames: [AnyHashable: CGRect] = [
        0: CGRect(x: 0, y: 0, width: 100, height: 40),
        1: CGRect(x: 100, y: 0, width: 100, height: 40),
        2: CGRect(x: 200, y: 0, width: 100, height: 40),
        3: CGRect(x: 0, y: 50, width: 150, height: 40),
        4: CGRect(x: 150, y: 50, width: 150, height: 40)
    ]

    // MARK: - Frame Tests

    @Test
    func frameWithoutSelectedTagShouldReturnNil() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: nil,
            dragLocation: nil,
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == nil)
    }

    @Test
    func frameWithUnknownSelectedTagShouldReturnNil() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 99,
            dragLocation: nil,
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == nil)
    }

    @Test
    func frameWithoutDragShouldReturnSelectedFrame() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 1,
            dragLocation: nil,
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == self.frames[1])
    }

    @Test
    func frameWhileDraggingShouldFollowLocation() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 0,
            dragLocation: CGPoint(x: 120, y: 20),
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == CGRect(x: 70, y: 0, width: 100, height: 40))
    }

    @Test
    func frameWhileDraggingShouldBeClampedToRowStart() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 1,
            dragLocation: CGPoint(x: -50, y: 20),
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == CGRect(x: 0, y: 0, width: 100, height: 40))
    }

    @Test
    func frameWhileDraggingShouldBeClampedToRowEnd() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 1,
            dragLocation: CGPoint(x: 400, y: 20),
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == CGRect(x: 200, y: 0, width: 100, height: 40))
    }

    @Test
    func frameWhileDraggingOnAnotherRowShouldUseHoveredItemSize() {
        let frame = SegmentedControlIndicator.frame(
            selectedTag: 0,
            dragLocation: CGPoint(x: 150, y: 70),
            rows: self.rows,
            frames: self.frames
        )
        #expect(frame == CGRect(x: 75, y: 50, width: 150, height: 40))
    }

    // MARK: - Row Frame Tests

    @Test
    func rowFrameShouldReturnUnionOfRowItems() {
        #expect(
            SegmentedControlIndicator.rowFrame(of: 1, rows: self.rows, frames: self.frames) ==
            CGRect(x: 0, y: 0, width: 300, height: 40)
        )
        #expect(
            SegmentedControlIndicator.rowFrame(of: 4, rows: self.rows, frames: self.frames) ==
            CGRect(x: 0, y: 50, width: 300, height: 40)
        )
    }

    @Test
    func rowFrameWithUnknownTagShouldReturnNil() {
        #expect(SegmentedControlIndicator.rowFrame(of: 99, rows: self.rows, frames: self.frames) == nil)
    }

    // MARK: - Tag Tests

    @Test("Tag should return the hovered or nearest item",
        arguments: [
            (CGPoint(x: 50, y: 20), 0),
            (CGPoint(x: 250, y: 20), 2),
            (CGPoint(x: 200, y: 70), 4),
            (CGPoint(x: -100, y: 20), 0),
            (CGPoint(x: 500, y: -100), 2),
            (CGPoint(x: 10, y: 200), 3)
        ]
    )
    func tagShouldReturnHoveredOrNearestItem(location: CGPoint, expectedTag: Int) {
        let tag = SegmentedControlIndicator.tag(at: location, tags: self.rows.flatMap { $0 }, frames: self.frames)
        #expect(tag == AnyHashable(expectedTag))
    }

    @Test
    func tagWithoutFramesShouldReturnNil() {
        #expect(SegmentedControlIndicator.tag(at: .zero, tags: [0, 1], frames: [:]) == nil)
    }

    // MARK: - Distance Tests

    @Test("Distance should return the horizontal and vertical distances",
        arguments: [
            (CGPoint(x: 50, y: 20), CGPoint.zero),
            (CGPoint(x: -10, y: 20), CGPoint(x: 10, y: 0)),
            (CGPoint(x: 130, y: 20), CGPoint(x: 30, y: 0)),
            (CGPoint(x: 50, y: -5), CGPoint(x: 0, y: 5)),
            (CGPoint(x: 120, y: 60), CGPoint(x: 20, y: 20))
        ]
    )
    func distanceShouldReturnDistances(point: CGPoint, expected: CGPoint) {
        let rect = CGRect(x: 0, y: 0, width: 100, height: 40)
        #expect(SegmentedControlIndicator.distance(from: point, to: rect) == expected)
    }
}
