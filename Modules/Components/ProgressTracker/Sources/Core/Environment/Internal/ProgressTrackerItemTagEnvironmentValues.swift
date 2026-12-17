//
//  ProgressTrackerItemTagEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerItemTag: AnyHashable?
}

extension View {

    func progressTrackerItemTag(_ tag: AnyHashable?) -> some View {
        self.environment(\.progressTrackerItemTag, tag)
    }
}
