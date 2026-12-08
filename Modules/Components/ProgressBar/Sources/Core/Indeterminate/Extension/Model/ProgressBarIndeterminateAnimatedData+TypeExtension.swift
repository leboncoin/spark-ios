//
//  ProgressBarIndeterminateAnimatedData+TypeExtension.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension ProgressBarIndeterminateAnimatedData {

    // MARK: - Initialization

    /// Create the animated data (leading space and width of the indicator) for an animation type.
    /// - Parameters:
    ///   - type: The current animation type. *nil* if the progress bar is not animated.
    ///   - trackWidth: The width of the track.
    ///   - indicatorMaxWidthRatio: The max width ratio of the indicator.
    init(
        type: ProgressBarIndeterminateAnimationType?,
        trackWidth: CGFloat,
        indicatorMaxWidthRatio: CGFloat
    ) {
        switch type {
        case .easeIn:
            let indicatorMaxWidth = trackWidth * indicatorMaxWidthRatio
            self.init(
                leadingSpaceWidth: (trackWidth - indicatorMaxWidth) / 2,
                indicatorWidth: indicatorMaxWidth
            )

        case .easeOut:
            self.init(
                leadingSpaceWidth: trackWidth,
                indicatorWidth: 0
            )

        case .reset, .none:
            self.init(
                leadingSpaceWidth: 0,
                indicatorWidth: 0
            )
        }
    }
}
