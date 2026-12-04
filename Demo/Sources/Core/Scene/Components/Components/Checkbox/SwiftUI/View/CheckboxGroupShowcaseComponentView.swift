//
//  CheckboxGroupShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

/// The Spark checkbox group built from a ``CheckboxGroupShowcaseModel``.
struct CheckboxGroupShowcaseComponentView: View {

    // MARK: - Properties

    let model: CheckboxGroupShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var selectedIDs: Binding<[Int]> {
        Binding(
            get: { self.model.selectedIDs },
            set: { self.model.selectedIDs = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.checkboxGroup()
            .sparkTheme(self.theme)
            .sparkCheckboxIntent(self.model.intent)
            .sparkCheckboxGroupAxis(self.model.axis)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func checkboxGroup() -> some View {
        if self.model.isCustomContent {
            // Items with custom label
            SparkCheckboxGroup(
                selectedIDs: self.selectedIDs,
                items: self.model.itemIDs.map { id in
                    CheckboxGroupItem(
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
            SparkCheckboxGroup(
                selectedIDs: self.selectedIDs,
                items: self.model.itemIDs.map { id in
                    CheckboxGroupItem(
                        id: id,
                        title: self.model.text(id: id),
                        isEnabled: self.model.isEnabled(id: id)
                    )
                }
            )
        }
    }
}
