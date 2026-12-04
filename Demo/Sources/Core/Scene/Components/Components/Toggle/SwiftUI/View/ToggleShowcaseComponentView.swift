//
//  ToggleShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark toggle built from a ``ToggleShowcaseModel``.
struct ToggleShowcaseComponentView: View {

    // MARK: - Properties

    let model: ToggleShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var isOn: Binding<Bool> {
        Binding(
            get: { self.model.isOn },
            set: { self.model.isOn = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.toggle()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func toggle() -> some View {
        switch self.model.content {
        // Without label
        case .none:
            SparkToggle(isOn: self.isOn)

        // With text
        case .text:
            SparkToggle(
                self.model.text,
                isOn: self.isOn
            )

        // With custom label
        case .custom:
            SparkToggle(
                isOn: self.isOn,
                label: {
                    VStack(alignment: .leading) {
                        Text(self.model.text)
                            .foregroundStyle(.orange)
                        Text(self.model.secondText)
                            .font(.footnote)
                            .foregroundStyle(.blue)
                    }
                }
            )
        }
    }
}
