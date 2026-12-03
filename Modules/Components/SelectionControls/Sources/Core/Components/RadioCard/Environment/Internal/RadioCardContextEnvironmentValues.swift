//
//  RadioCardContextEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var radioCardContext: RadioCardContext = .collecting
}

extension View {

    func radioCardContext(_ value: RadioCardContext) -> some View {
        self.environment(\.radioCardContext, value)
    }
}
