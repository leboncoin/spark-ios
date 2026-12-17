//
//  ProgressTrackerIsUpcomingStepSelectableEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerIsUpcomingStepSelectable: Bool = false
}

public extension View {

    /// Allow or not the user to tap on the **upcoming** steps
    /// of the ``SparkHProgressTracker`` to update the selection.
    ///
    /// When *false*, only the current step and the previous steps are interactive.
    /// When *true*, all the (enabled) steps are interactive.
    ///
    /// The default value for this property is *false*.
    func sparkProgressTrackerIsUpcomingStepSelectable(_ isSelectable: Bool) -> some View {
        self.environment(\.progressTrackerIsUpcomingStepSelectable, isSelectable)
    }
}
