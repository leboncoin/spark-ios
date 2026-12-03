//
//  TextEditorConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 11/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct TextEditorConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = TextEditorConfiguration
    typealias ComponentUIView = TextEditorUIView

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
                    values: TextEditorIntent.allCases,
                    selectedValue: self.configuration.intent
                )

                TextFieldConfigurationItemView(
                    name: "placeholder",
                    text: self.configuration.placeholder
                )

                ToggleConfigurationItemView(
                    name: "is editable",
                    isOn: self.configuration.uiKitIsEditable
                )

                ToggleConfigurationItemView(
                    name: "is scroll enabled",
                    isOn: self.configuration.uiKitIsScrollEnabled
                )
            }
        )
    }
}
#endif
