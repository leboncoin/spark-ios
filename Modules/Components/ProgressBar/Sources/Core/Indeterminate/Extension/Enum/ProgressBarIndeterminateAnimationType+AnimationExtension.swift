//
//  ProgressBarIndeterminateAnimationType+AnimationExtension.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension ProgressBarIndeterminateAnimationType {

    // MARK: - Initialization

    /// The first animation type: **easeIn** if the progress bar is animated, *nil* otherwise.
    init?(isAnimated: Bool) {
        guard isAnimated else { return nil }

        self = .easeIn
    }

    // MARK: - Properties

    /// The next animation type: *easeIn* -> *easeOut* -> *reset* -> *easeIn* ...
    var nextType: Self {
        return switch self {
        case .easeIn: .easeOut
        case .easeOut: .reset
        case .reset: .easeIn
        }
    }

    // MARK: - Methods

    /// The SwiftUI animation of the type with the given duration. *nil* for the **reset** type.
    func animation(duration: TimeInterval) -> Animation? {
        return switch self {
        case .easeIn: .easeIn(duration: duration)
        case .easeOut: .easeOut(duration: duration)
        case .reset: nil
        }
    }
}
