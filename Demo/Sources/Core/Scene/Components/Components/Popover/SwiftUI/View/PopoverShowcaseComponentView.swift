//
//  PopoverShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentPopover

/// The Spark popover built from a ``PopoverShowcaseModel``.
/// The popover is presented from a button.
struct PopoverShowcaseComponentView: View {

    // MARK: - Properties

    let model: PopoverShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isPresented: Bool = false

    // MARK: - View

    var body: some View {
        // Anchor button presenting the popover
        Button(action: {
            self.isPresented = true
        }, label: {
            Text("Show popover")
        })
        .buttonStyle(.borderedProminent)
        .popover(
            theme: self.theme,
            intent: self.model.intent,
            isPresented: self.$isPresented,
            arrowEdge: self.model.arrowEdge
        ) { colors in
            Text(self.model.text)
                .foregroundStyle(colors.foreground.color)
                .frame(width: 300)
        }
    }
}
