//
//  PopoverConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct PopoverConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = PopoverConfiguration
    typealias ComponentUIView = UIButton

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
            componentView: {
                self.componentImplementationViewRepresentable
            },
            mainItemsView: {
                EnumConfigurationItemView(
                    name: "intent",
                    values: PopoverIntent.allCases,
                    selectedValue: self.configuration.intent
                )

                TextFieldConfigurationItemView(
                    name: "text",
                    text: self.configuration.text
                )

                ToggleConfigurationItemView(
                    name: "show arrow",
                    isOn: self.configuration.uiKitShowArrow
                )
            }
        )
    }
}
#endif
