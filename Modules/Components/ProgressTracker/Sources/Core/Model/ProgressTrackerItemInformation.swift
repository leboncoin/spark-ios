//
//  ProgressTrackerItemInformation.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The information of an item collected by the progress tracker.
struct ProgressTrackerItemInformation: Equatable {

    // MARK: - Properties

    let tag: AnyHashable
    let isEnabled: Bool
}
