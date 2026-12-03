//
//  CheckboxCardConfigurationView.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

struct CheckboxCardConfigurationView: ConfigurationViewable, ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = CheckboxCardConfiguration
    typealias ComponentUIView = UIView

    // MARK: - Properties

    var configuration: Binding<Configuration>
    var componentImplementationViewRepresentable: ComponentImplementationRepresentable?

    // MARK: - Initialization

    init(configuration: Binding<Configuration>) {
        self.configuration = configuration
    }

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
            framework: self.framework,
            componentView: {
                CheckboxCardImplementationView(configuration: self.configuration)
            },
            mainItemsView: {
                EnumConfigurationItemView(
                    name: "intent",
                    values: CheckboxIntent.allCases,
                    selectedValue: self.configuration.intent
                )

                EnumConfigurationItemView(
                    name: "orientation",
                    values: SelectionCardOrientation.allCases,
                    selectedValue: self.configuration.orientation
                )

                ToggleConfigurationItemView(
                    name: "is checkbox hidden",
                    isOn: self.configuration.isCheckboxHidden
                )

                StepperConfigurationItemView(
                    name: "number of cards",
                    value: self.configuration.numberOfCards,
                    bounds: 2...4,
                    step: 1
                )

                ToggleConfigurationItemView(
                    name: "show description",
                    isOn: self.configuration.showDescription
                )

                ToggleConfigurationItemView(
                    name: "show addon",
                    isOn: self.configuration.showAddon
                )

                ToggleConfigurationItemView(
                    name: "is last card disabled",
                    isOn: self.configuration.isLastCardDisabled
                )
            }
        )
    }
}
