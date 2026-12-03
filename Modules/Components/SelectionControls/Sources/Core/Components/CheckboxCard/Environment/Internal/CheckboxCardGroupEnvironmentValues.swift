//
//  CheckboxCardGroupEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var checkboxCardGroup: CheckboxCardGroupContext = .init()
}

extension View {

    func checkboxCardGroup(_ value: CheckboxCardGroupContext) -> some View {
        self.environment(\.checkboxCardGroup, value)
    }
}
