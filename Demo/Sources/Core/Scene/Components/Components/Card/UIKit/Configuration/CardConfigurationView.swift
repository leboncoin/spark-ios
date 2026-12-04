//
//  CardConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 02/12/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct CardConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = CardConfiguration
    typealias ComponentUIView = SparkUICard

    // MARK: - Properties

    var configuration: Binding<Configuration>
    let componentImplementationViewRepresentable: ComponentImplementationRepresentable

    // MARK: - Initialization

    init(
        configuration: Binding<Configuration>,
        componentImplementationViewRepresentable: ComponentImplementationRepresentable
    ) {
        self.configuration = configuration
        self.componentImplementationViewRepresentable = componentImplementationViewRepresentable
    }

    // MARK: - View

    var body: some View {
        ComponentConfigurationView(
            configuration: self.configuration,
            componentView: { self.componentImplementationViewRepresentable },
            mainItemsView: {
                self.itemsView()
            }
        )
    }

    @ViewBuilder
    private func itemsView() -> some View {
        EnumConfigurationItemView(
            name: "intent",
            values: CardIntent.allCases,
            selectedValue: self.configuration.intent
        )

        EnumConfigurationItemView(
            name: "variant",
            values: CardVariant.allCases,
            selectedValue: self.configuration.variant
        )

        ToggleConfigurationItemView(
            name: "is highlighted",
            isOn: self.configuration.isHighlighted
        )

        ToggleConfigurationItemView(
            name: "is padding",
            isOn: self.configuration.uiKitIsPadding
        )
    }
}
#endif
