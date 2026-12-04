//
//  RadioButtonShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark radio button built from a ``RadioButtonShowcaseModel``.
struct RadioButtonShowcaseComponentView: View {

    // MARK: - Properties

    let model: RadioButtonShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var isSelected: Binding<Bool> {
        Binding(
            get: { self.model.isSelected },
            set: { self.model.isSelected = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.radioButton()
            .sparkTheme(self.theme)
            .sparkRadioButtonIntent(self.model.intent)
            .sparkRadioButtonIsAnimated(self.model.isAnimated)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func radioButton() -> some View {
        switch self.model.content {
        // Without label
        case .none:
            SparkRadioButton(isSelected: self.isSelected)

        // With text
        case .text:
            SparkRadioButton(
                self.model.text,
                isSelected: self.isSelected
            )

        // With custom label
        case .custom:
            SparkRadioButton(
                isSelected: self.isSelected,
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
