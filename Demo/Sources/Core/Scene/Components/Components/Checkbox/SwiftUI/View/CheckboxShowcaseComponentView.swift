//
//  CheckboxShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark checkbox built from a ``CheckboxShowcaseModel``.
struct CheckboxShowcaseComponentView: View {

    // MARK: - Properties

    let model: CheckboxShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selectionState: Binding<CheckboxSelectionState> {
        Binding(
            get: { self.model.selectionState },
            set: { self.model.selectionState = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.checkbox()
            .sparkTheme(self.theme)
            .sparkCheckboxIntent(self.model.intent)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func checkbox() -> some View {
        switch self.model.content {
        // Without label
        case .none:
            SparkCheckbox(selectionState: self.selectionState)

        // With text
        case .text:
            SparkCheckbox(
                self.model.text,
                selectionState: self.selectionState
            )

        // With custom label
        case .custom:
            SparkCheckbox(
                selectionState: self.selectionState,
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
