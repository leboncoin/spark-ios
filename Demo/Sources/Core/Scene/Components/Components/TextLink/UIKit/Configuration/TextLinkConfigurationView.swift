//
//  TextLinkConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 10/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct TextLinkConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = TextLinkConfiguration
    typealias ComponentUIView = SparkUITextLink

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
            values: TextLinkDemoIntent.allCases,
            selectedValue: self.configuration.intent
        )

        if self.configuration.wrappedValue.intent == .custom {
            ColorTokensConfigurationItemView(
                selectedValue: self.configuration.intentCustomColorToken
            )
        }

        EnumConfigurationItemView(
            name: "variant",
            values: TextLinkVariant.allCases,
            selectedValue: self.configuration.variant
        )

        EnumConfigurationItemView(
            name: "typography",
            values: TextLinkTypography.allCases,
            selectedValue: self.configuration.typography
        )

        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.configuration.icon
        )

        ToggleConfigurationItemView(
            name: "is long text",
            isOn: self.configuration.isLongText
        )

        if !self.configuration.wrappedValue.isLongText {
            TextFieldConfigurationItemView(
                name: "text",
                text: self.configuration.text
            )
        }

        EnumConfigurationItemView(
            name: "alignment (content)",
            values: TextLinkAlignment.allCases,
            selectedValue: self.configuration.alignment
        )

        EnumConfigurationItemView(
            name: "alignment (text)",
            values: NSTextAlignment.allCases,
            selectedValue: self.configuration.uiKitTextAlignment
        )

        StepperConfigurationItemView(
            name: "number of line",
            value: self.configuration.numberOfLine,
            bounds: 0...10,
            step: 1
        )

        EnumConfigurationItemView(
            name: "line break mode",
            values: NSLineBreakMode.allCases,
            selectedValue: self.configuration.uiKitLineBreakMode
        )
    }
}
#endif
