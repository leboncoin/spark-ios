//
//  RadioCardGroupEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var radioCardGroup: RadioCardGroupContext = .init()
}

extension View {

    func radioCardGroup(_ value: RadioCardGroupContext) -> some View {
        self.environment(\.radioCardGroup, value)
    }
}
