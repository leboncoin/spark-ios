//
//  ProgressTrackerOrientationEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerOrientation: ProgressTrackerOrientation = .horizontal
}

extension View {

    func progressTrackerOrientation(_ orientation: ProgressTrackerOrientation) -> some View {
        self.environment(\.progressTrackerOrientation, orientation)
    }
}
