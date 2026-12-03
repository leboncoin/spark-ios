//
//  CheckboxIsPressedEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var checkboxIsPressed: Bool = false
}

extension View {

    func checkboxIsPressed(_ value: Bool) -> some View {
        self.environment(\.checkboxIsPressed, value)
    }
}
