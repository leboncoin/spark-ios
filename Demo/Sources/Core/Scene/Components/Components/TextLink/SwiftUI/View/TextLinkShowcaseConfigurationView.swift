//
//  TextLinkShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentTextLink

/// The configuration of the playground text link.
struct TextLinkShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: TextLinkShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                TextLinkShowcaseComponentView(model: self.model)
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
            values: TextLinkDemoIntent.allCases,
            selectedValue: self.$model.intent
        )

        if self.model.intent == .custom {
            ColorTokensConfigurationItemView(
                selectedValue: self.$model.intentCustomColorToken
            )
        }

        EnumConfigurationItemView(
            name: "variant",
            values: TextLinkVariant.allCases,
            selectedValue: self.$model.variant
        )
        EnumConfigurationItemView(
            name: "typography",
            values: TextLinkTypography.allCases,
            selectedValue: self.$model.typography
        )
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )

        if self.model.icon != nil {
            EnumConfigurationItemView(
                name: "alignment (content)",
                values: TextLinkAlignment.allCases,
                selectedValue: self.$model.alignment
            )
        }

        ToggleConfigurationItemView(name: "is highlight range", isOn: self.$model.isHighlightRange)

        if !self.model.isHighlightRange {
            TextFieldConfigurationItemView(name: "text", text: self.$model.text)
        }

        EnumConfigurationItemView(
            name: "alignment (text)",
            values: TextAlignment.allCases,
            selectedValue: self.$model.textAlignment
        )
        StepperConfigurationItemView(
            name: "number of lines",
            value: self.$model.numberOfLines,
            bounds: 0...10,
            step: 1
        )
    }
}

#Preview {
    TextLinkShowcaseConfigurationView(model: .init())
}
