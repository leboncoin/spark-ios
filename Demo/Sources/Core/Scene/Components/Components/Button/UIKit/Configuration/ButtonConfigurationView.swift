//
//  ButtonConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct ButtonConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = ButtonConfiguration
    typealias ComponentUIView = SparkUIButton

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
        OptionalEnumConfigurationItemView(
            name: "appearance",
            values: ButtonAppearance.allCases,
            selectedValue: self.configuration.appearance
        )

        if self.configuration.wrappedValue.appearance == nil {
            EnumConfigurationItemView(
                name: "intent",
                values: ButtonIntent.allCases,
                selectedValue: self.configuration.intent
            )

            EnumConfigurationItemView(
                name: "variant",
                values: ButtonVariant.allCases,
                selectedValue: self.configuration.variant
            )
        }

        EnumConfigurationItemView(
            name: "shape",
            values: ButtonShape.allCases,
            selectedValue: self.configuration.shape
        )

        EnumConfigurationItemView(
            name: "size",
            values: ButtonSize.allCases,
            selectedValue: self.configuration.size
        )

        EnumConfigurationItemView(
            name: "alignment",
            values: ButtonAlignment.allCases,
            selectedValue: self.configuration.alignment
        )

        ToggleConfigurationItemView(
            name: "is loading",
            isOn: self.configuration.isLoading
        )

        ToggleConfigurationItemView(
            name: "remove styles",
            isOn: self.configuration.removeStyles
        )

        ToggleConfigurationItemView(
            name: "animate icon",
            isOn: self.configuration.animateIcon
        )

        EnumConfigurationItemView(
            name: "content visibility",
            values: ButtonContentVisibility.allCases,
            selectedValue: self.configuration.contentVisibility
        )

        ToggleConfigurationItemView(
            name: "has feedback (device only)",
            isOn: self.configuration.hasFeedback
        )
    }

    @ViewBuilder
    private func otherSectionItemsView() -> some View {
        ForEach(ButtonControlState.allCases, id: \.rawValue) { state in
            let content = switch state {
            case .normal: self.configuration.uiKitContentNormal
            case .highlighted: self.configuration.uiKitContentHighlighted
            case .disabled: self.configuration.uiKitContentDisabled
            case .selected: self.configuration.uiKitContentSelected
            }

            Section("\(state.name) State") {
                OptionalEnumConfigurationItemView(
                    name: "icon",
                    values: Iconography.allCases,
                    selectedValue: content.icon
                )

                TextFieldConfigurationItemView(
                    name: "text",
                    text: content.title
                )

                ToggleConfigurationItemView(
                    name: "is attributed title",
                    isOn: content.isAttributedTitle
                )
            }
        }
    }
}
#endif
