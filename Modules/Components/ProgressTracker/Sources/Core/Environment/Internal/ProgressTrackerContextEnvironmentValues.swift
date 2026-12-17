//
//  ProgressTrackerContextEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerContext: ProgressTrackerContext = .collecting
}

extension View {

    func progressTrackerContext(_ context: ProgressTrackerContext) -> some View {
        self.environment(\.progressTrackerContext, context)
    }
}
