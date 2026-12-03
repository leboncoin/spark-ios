//
//  RadioGroupShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark radio group built from a ``RadioGroupShowcaseModel``.
struct RadioGroupShowcaseComponentView: View {

    // MARK: - Properties

    let model: RadioGroupShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selectedID: Binding<Int?> {
        Binding(
            get: { self.model.selectedID },
            set: { self.model.selectedID = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.radioGroup()
            .sparkTheme(self.theme)
            .sparkRadioButtonIntent(self.model.intent)
            .sparkRadioGroupAxis(self.model.axis)
            .sparkRadioButtonIsAnimated(self.model.isAnimated)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func radioGroup() -> some View {
        if self.model.isCustomContent {
            // Items with custom label
            SparkRadioGroup(
                selectedID: self.selectedID,
                items: self.model.itemIDs.map { id in
                    RadioGroupItem(
                        id: id,
                        isEnabled: self.model.isEnabled(id: id),
                        label: {
                            VStack(alignment: .leading) {
                                Text(self.model.text(id: id))
                                    .foregroundStyle(.orange)
                                Text("is amazing")
                                    .font(.footnote)
                                    .foregroundStyle(.blue)
                            }
                        }
                    )
                }
            )
        } else {
            // Items with title
            SparkRadioGroup(
                selectedID: self.selectedID,
                items: self.model.itemIDs.map { id in
                    RadioGroupItem(
                        id: id,
                        title: self.model.text(id: id),
                        isEnabled: self.model.isEnabled(id: id)
                    )
                }
            )
        }
    }
}
