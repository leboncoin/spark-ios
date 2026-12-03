//
//  CheckboxCardContextEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var checkboxCardContext: CheckboxCardContext = .collecting
}

extension View {

    func checkboxCardContext(_ value: CheckboxCardContext) -> some View {
        self.environment(\.checkboxCardContext, value)
    }
}
