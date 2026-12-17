//
//  SegmentedControlIndicator.swift
//  SparkComponentSegmentedControl
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// Computes the frame of the selection indicator and the item hovered by a location.
enum SegmentedControlIndicator {

    // MARK: - Methods

    /// The frame of the indicator: the selected item frame,
    /// or, while the indicator is dragged, a frame following the location, clamped to the row of the hovered item.
    static func frame(
        selectedTag: AnyHashable?,
        dragLocation: CGPoint?,
        rows: [[AnyHashable]],
        frames: [AnyHashable: CGRect]
    ) -> CGRect? {
        guard let selectedTag,
              let selectedFrame = frames[selectedTag] else {
            return nil
        }

        guard let dragLocation,
              let hoveredTag = self.tag(at: dragLocation, tags: rows.flatMap { $0 }, frames: frames),
              let hoveredFrame = frames[hoveredTag],
              let rowFrame = self.rowFrame(of: hoveredTag, rows: rows, frames: frames) else {
            return selectedFrame
        }

        let width = hoveredFrame.width
        let originX = min(max(dragLocation.x - width / 2, rowFrame.minX), rowFrame.maxX - width)
        return CGRect(x: originX, y: hoveredFrame.minY, width: width, height: hoveredFrame.height)
    }

    /// The union of the frames of the items on the same row than the tag.
    static func rowFrame(
        of tag: AnyHashable,
        rows: [[AnyHashable]],
        frames: [AnyHashable: CGRect]
    ) -> CGRect? {
        rows
            .first { $0.contains(tag) }?
            .compactMap { frames[$0] }
            .reduce(nil) { result, frame in result?.union(frame) ?? frame }
    }

    /// The tag of the item under (or the nearest of) the location: the nearest row first, then the nearest item.
    static func tag(
        at location: CGPoint,
        tags: [AnyHashable],
        frames: [AnyHashable: CGRect]
    ) -> AnyHashable? {
        tags
            .compactMap { tag in frames[tag].map { (tag, $0) } }
            .min { lhs, rhs in
                let lhsDistance = self.distance(from: location, to: lhs.1)
                let rhsDistance = self.distance(from: location, to: rhs.1)
                return (lhsDistance.y, lhsDistance.x) < (rhsDistance.y, rhsDistance.x)
            }?
            .0
    }

    /// The horizontal and vertical distances between the point and the rect (0 when inside).
    static func distance(from point: CGPoint, to rect: CGRect) -> CGPoint {
        CGPoint(
            x: max(rect.minX - point.x, 0, point.x - rect.maxX),
            y: max(rect.minY - point.y, 0, point.y - rect.maxY)
        )
    }
}
