//
//  PopoverShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentPopover

/// The configuration of the playground popover.
struct PopoverShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: PopoverShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                PopoverShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "intent",
            values: PopoverIntent.allCases,
            selectedValue: self.$model.intent
        )
        TextFieldConfigurationItemView(name: "text", text: self.$model.text)

        #if os(macOS)
        EnumConfigurationItemView(
            name: "arrow edge",
            values: Edge.allCases,
            selectedValue: self.$model.arrowEdge
        )
        #endif
    }
}

#Preview {
    PopoverShowcaseConfigurationView(model: .init())
}
