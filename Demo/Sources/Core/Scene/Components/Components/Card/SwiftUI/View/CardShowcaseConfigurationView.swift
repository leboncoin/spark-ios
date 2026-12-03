//
//  CardShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The configuration of the playground card.
struct CardShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: CardShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                CardShowcaseComponentView(model: self.model)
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
            values: CardIntent.allCases,
            selectedValue: self.$model.intent
        )
        EnumConfigurationItemView(
            name: "variant",
            values: CardVariant.allCases,
            selectedValue: self.$model.variant
        )
        ToggleConfigurationItemView(name: "is highlighted", isOn: self.$model.isHighlighted)
        EnumConfigurationItemView(
            name: "padding",
            values: CardPadding.allCases,
            selectedValue: self.$model.padding
        )
        ToggleConfigurationItemView(name: "is action", isOn: self.$model.isAction)
        OptionalEnumConfigurationItemView(
            name: "header type",
            values: CardShowcaseHeaderType.allCases,
            selectedValue: self.$model.headerType
        )

        if self.model.headerType != nil {
            TextFieldConfigurationItemView(name: "header", text: self.$model.header)
            EnumConfigurationItemView(
                name: "header position",
                values: CardHeaderPosition.allCases,
                selectedValue: self.$model.headerPosition
            )
        }
    }
}

#Preview {
    CardShowcaseConfigurationView(model: .init())
}
