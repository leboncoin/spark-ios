//
//  TextFieldConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 11/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct TextFieldConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = TextFieldConfiguration
    typealias ComponentUIView = TextFieldUIView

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
                TextFieldCommonConfigurationView(
                    configuration: self.configuration
                )
            },
            otherSectionItemsView: {
                TextFieldCommonContentSideConfigurationView(
                    configuration: self.configuration
                )
            }
        )
    }
}
#endif
