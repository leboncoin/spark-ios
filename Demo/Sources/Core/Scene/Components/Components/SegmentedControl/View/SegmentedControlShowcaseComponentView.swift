//
//  SegmentedControlShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedControl

/// The Spark segmented control built from a ``SegmentedControlShowcaseModel``.
struct SegmentedControlShowcaseComponentView: View {

    // MARK: - Properties

    let model: SegmentedControlShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value
    @State private var selection: Int = 0

    // MARK: - View

    var body: some View {
        SparkSegmentedControl(selection: self.$selection) {
            ForEach(0..<self.model.numberOfItems, id: \.self) { index in
                self.item(index)
                    .disabled(self.model.isItemDisabled && index == 1)
            }
        }
        .sparkTheme(self.theme)
        .sparkSegmentedControlRowLength(self.model.rowLength)
        .disabled(!self.model.isEnabled.value)
    }

    // MARK: - Item

    @ViewBuilder
    private func item(_ index: Int) -> some View {
        let text = "\(self.model.text) \(index + 1)"

        switch self.model.contentType {
        // Icon
        case .icon:
            SparkSegmentedControlItem(
                tag: index,
                icon: Image(icon: self.model.icon)
            )

        // Text and icon
        case .iconAndText:
            SparkSegmentedControlItem(
                tag: index,
                text: text,
                icon: Image(icon: self.model.icon)
            )

        // Custom label
        case .custom:
            SparkSegmentedControlItem(tag: index) {
                VStack {
                    Image(icon: self.model.icon)
                    Text(text)
                }
            }

        // Text
        case .text, .multiple:
            SparkSegmentedControlItem(
                tag: index,
                text: text
            )
        }
    }
}
