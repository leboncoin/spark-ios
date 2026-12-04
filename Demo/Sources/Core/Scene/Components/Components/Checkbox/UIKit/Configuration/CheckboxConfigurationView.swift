//
//  CheckboxConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct CheckboxConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = CheckboxConfiguration
    typealias ComponentUIView = SparkUICheckbox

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
            values: CheckboxIntent.allCases,
            selectedValue: self.configuration.intent
        )

        TextFieldConfigurationItemView(
            name: "text",
            text: self.configuration.text
        )

        ToggleConfigurationItemView(
            name: "is attributed text",
            isOn: self.configuration.uiKitIsAttributedText
        )

        ToggleConfigurationItemView(
            name: "use selection state",
            isOn: self.configuration.uiKitUseSelectionState
        )

        if self.configuration.wrappedValue.uiKitUseSelectionState {
            EnumConfigurationItemView(
                name: "selection state",
                values: CheckboxSelectionState.allCases,
                selectedValue: self.configuration.uiKitSelectionState
            )
        }

        ToggleConfigurationItemView(
            name: "is animated",
            isOn: self.configuration.uiKitIsAnimated
        )
    }
}
#endif
