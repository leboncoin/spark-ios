//
//  SpinnerConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct SpinnerConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = SpinnerConfiguration
    typealias ComponentUIView = SparkUISpinner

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
                EnumConfigurationItemView(
                    name: "intent",
                    values: SpinnerDemoIntent.allCases,
                    selectedValue: self.configuration.intent
                )

                if self.configuration.wrappedValue.intent == .custom {
                    ColorTokensConfigurationItemView(
                        selectedValue: self.configuration.intentCustomColorToken
                    )
                }

                EnumConfigurationItemView(
                    name: "size",
                    values: SpinnerSize.allCases,
                    selectedValue: self.configuration.size
                )
            }
        )
    }
}
#endif
