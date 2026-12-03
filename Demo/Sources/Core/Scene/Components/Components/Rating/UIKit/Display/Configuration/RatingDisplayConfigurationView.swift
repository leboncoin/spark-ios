//
//  RatingDisplayConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct RatingDisplayConfigurationView: ConfigurationUIViewable {
    // MARK: - Type Alias

    typealias Configuration = RatingDisplayConfiguration
    typealias ComponentUIView = SparkUIRatingDisplay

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
                StepperConfigurationItemView(
                    name: "rating",
                    value: self.configuration.rating,
                    bounds: 0...5,
                    step: 0.25
                )

                EnumConfigurationItemView(
                    name: "stars",
                    values: RatingDisplayStars.allCases,
                    selectedValue: self.configuration.stars
                )

                EnumConfigurationItemView(
                    name: "size",
                    values: RatingDisplaySize.allCases,
                    selectedValue: self.configuration.size
                )

                TextFieldConfigurationItemView(
                    name: "text",
                    text: self.configuration.text
                )

                TextFieldConfigurationItemView(
                    name: "count text",
                    text: self.configuration.countText
                )

                TextFieldConfigurationItemView(
                    name: "additional text",
                    text: self.configuration.additionalText
                )

                ToggleConfigurationItemView(
                    name: "is attributed text",
                    isOn: self.configuration.uiKitIsAttributedText
                )
            }
        )
    }
}
#endif
