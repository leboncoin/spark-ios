//
//  ProgressTrackerStepEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerStep: ProgressTrackerStep = .init()
}

extension View {

    func progressTrackerStep(_ step: ProgressTrackerStep) -> some View {
        self.environment(\.progressTrackerStep, step)
    }
}
