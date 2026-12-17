//
//  ProgressTrackerStateDeprecated.swift
//  SparkComponentProgressTracker
//
//  Created by Michael Zimmermann on 11.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkCommon

/// The possible states of the progress tracker
struct ProgressTrackerStateDeprecated: Updateable, Equatable {
    var isEnabled: Bool
    var isPressed: Bool
    var isSelected: Bool

    static var normal = ProgressTrackerStateDeprecated(isEnabled: true, isPressed: false, isSelected: false)

    static var disabled = ProgressTrackerStateDeprecated(isEnabled: false, isPressed: false, isSelected: false)

    static var selected = ProgressTrackerStateDeprecated(isEnabled: true, isPressed: false, isSelected: true)

    static var pressed = ProgressTrackerStateDeprecated(isEnabled: true, isPressed: true, isSelected: false)

    var isDisabled: Bool {
        return !self.isEnabled
    }
}
