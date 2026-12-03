//
//  RadioButtonIsPressedEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var radioButtonIsPressed: Bool = false
}

extension View {

    func radioButtonIsPressed(_ value: Bool) -> some View {
        self.environment(\.radioButtonIsPressed, value)
    }
}
