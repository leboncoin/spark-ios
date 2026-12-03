//
//  TypographyCustomView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 08/02/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkTheming

// MARK: - Configuration

/// The values of the custom typography, shared between the cell and the sidebar.
struct TypographyCustomConfiguration: Hashable {

    // MARK: - Properties

    var size: CGFloat = 16
    var weight: TypographyFontWeight = .regular
    var style: TypographyFontStyle = .body
}

// MARK: - View

/// The preview of the custom typography (displayed in the custom cell).
struct TypographyCustomView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    let configuration: TypographyCustomConfiguration

    // MARK: - View

    var body: some View {
        Text("custom")
            .font(self.theme.value.typography.custom(
                size: self.configuration.size,
                weight: self.configuration.weight,
                style: self.configuration.style
            ).font)
    }
}

// MARK: - Configuration View

/// The configuration of the custom typography (displayed in the sidebar).
struct TypographyCustomConfigurationView: View {

    // MARK: - Properties

    @Binding var configuration: TypographyCustomConfiguration

    // MARK: - View

    var body: some View {
        Section {
            SliderConfigurationItemView(
                name: "size",
                selectedValue: self.$configuration.size,
                range: 8...100,
                step: 2,
                showValue: true
            )

            EnumConfigurationItemView(
                name: "weight",
                values: TypographyFontWeight.allCases,
                selectedValue: self.$configuration.weight
            )

            EnumConfigurationItemView(
                name: "style",
                values: TypographyFontStyle.allCases,
                selectedValue: self.$configuration.style
            )
        }
    }
}
