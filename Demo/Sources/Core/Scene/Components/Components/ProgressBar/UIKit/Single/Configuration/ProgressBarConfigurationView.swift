//
//  ProgressBarConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct ProgressBarConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = ProgressBarConfiguration
    typealias ComponentUIView = SparkUIProgressBar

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
                    values: ProgressBarIntent.allCases,
                    selectedValue: self.configuration.intent
                )

                EnumConfigurationItemView(
                    name: "shape",
                    values: ProgressBarShape.allCases,
                    selectedValue: self.configuration.shape
                )

                StepperConfigurationItemView(
                    name: "value",
                    value: self.configuration.value,
                    bounds: 0...100,
                    step: self.configuration.step.wrappedValue
                )

                StepperConfigurationItemView(
                    name: "stepper",
                    value: self.configuration.step,
                    bounds: 0...100,
                    step: 1
                )
            }
        )
    }
}
#endif
