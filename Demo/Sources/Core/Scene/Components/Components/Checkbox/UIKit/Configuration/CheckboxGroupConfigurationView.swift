//
//  CheckboxGroupConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct CheckboxGroupConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = CheckboxGroupConfiguration
    typealias ComponentUIView = SparkUICheckboxGroupInt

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
            },
            otherSectionItemsView: {
                self.otherSectionItemsView()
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

        EnumConfigurationItemView(
            name: "axis",
            values: RadioGroupAxis.allCases,
            selectedValue: self.configuration.axis
        )

        ToggleConfigurationItemView(
            name: "can animated",
            isOn: self.configuration.uiKitCanAnimated
        )

        if self.configuration.wrappedValue.uiKitCanAnimated {
            ToggleConfigurationItemView(
                name: "is animated",
                isOn: self.configuration.uiKitIsAnimated
            )
        }
    }

    @ViewBuilder
    private func otherSectionItemsView() -> some View {
        Section("Items") {
            StepperConfigurationItemView(
                name: "no. of items",
                value: self.configuration.numberOfItems,
                bounds: 2...4
            )
        }

        ForEach(self.configuration.items, id: \.id) { item in
            Section("Item \(item.id)") {
                ToggleConfigurationItemView(
                    name: "is long text",
                    isOn: item.isLongText
                )

                ToggleConfigurationItemView(
                    name: "is attributed text",
                    isOn: item.isAttributedText
                )

                ToggleConfigurationItemView(
                    name: "is enabled",
                    isOn: item.isEnabled
                )

                ToggleConfigurationItemView(
                    name: "is selected",
                    isOn: item.uikitIsSelected
                )
            }
        }
    }
}
#endif
