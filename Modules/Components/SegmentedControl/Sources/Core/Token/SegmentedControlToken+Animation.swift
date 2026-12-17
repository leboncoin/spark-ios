//
//  SegmentedControlToken+Animation.swift
//  SparkComponentSegmentedControl
//
//  Created by Robin Lemaire on 25/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

// MARK: - Animation

public extension SegmentedControlToken {

    /// Contains the theme-independent animation values of the SegmentedControl.
    struct Animation: Equatable {

        // MARK: - Properties

        /// The duration of the animation applied when the pressed state changes is 150ms.
        public let pressedDuration: TimeInterval = 0.15

        /// The duration of the animation applied when the pressed state changes is 150ms.
        @available(*, deprecated, renamed: "pressedDuration")
        public var selectionDuration: TimeInterval {
            self.pressedDuration
        }

        /// The animation applied when the pressed state changes (ease in out, ``pressedDuration``).
        public var pressed: SwiftUI.Animation {
            .easeInOut(duration: self.pressedDuration)
        }

        /// The response of the spring animation applied when the selection changes is 300ms.
        public let selectionResponse: TimeInterval = 0.3

        /// The damping fraction of the spring animation applied when the selection changes is 0.85.
        public let selectionDampingFraction: Double = 0.85

        /// The animation applied when the selection changes
        /// (spring with ``selectionResponse`` and ``selectionDampingFraction``, close to the native segmented control).
        /// The selected indicator slides from the previous item to the new one.
        public var selection: SwiftUI.Animation {
            .spring(response: self.selectionResponse, dampingFraction: self.selectionDampingFraction)
        }

        /// The duration of the animation applied when the selection changes and the *Reduce Motion* is enabled is 150ms.
        public let reducedMotionSelectionDuration: TimeInterval = 0.15

        /// The animation applied when the selection changes and the *Reduce Motion* is enabled
        /// (ease in out, ``reducedMotionSelectionDuration``).
        /// The selected indicator doesn't slide, it fades out on the previous item and fades in on the new one.
        public var reducedMotionSelection: SwiftUI.Animation {
            .easeInOut(duration: self.reducedMotionSelectionDuration)
        }

        /// The animation applied when the dragged indicator follows the finger (interactive spring).
        public var drag: SwiftUI.Animation {
            .interactiveSpring(response: 0.25, dampingFraction: 0.86)
        }

        // MARK: - Getter

        /// Returns the animation applied when the selection changes.
        /// - Parameter isReduceMotionEnabled: `true` if the *Reduce Motion* accessibility setting is enabled.
        public func selection(isReduceMotionEnabled: Bool) -> SwiftUI.Animation {
            isReduceMotionEnabled ? self.reducedMotionSelection : self.selection
        }
    }
}
