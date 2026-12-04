//
//  AwarenessCardShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard

/// The configuration of the playground awareness card.
struct AwarenessCardShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: AwarenessCardShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                AwarenessCardShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "intent",
            values: CardIntent.allCases,
            selectedValue: self.$model.intent
        )
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        EnumConfigurationItemView(
            name: "content type",
            values: AwarenessCardContentType.allCases,
            selectedValue: self.$model.contentType
        )
        ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)

        if self.model.contentType != .description {
            TextFieldConfigurationItemView(name: "title", text: self.$model.title)

            if self.model.isCustomContent {
                TextFieldConfigurationItemView(name: "second title", text: self.$model.titleSecondText)
            }
        }

        if self.model.contentType != .title {
            TextFieldConfigurationItemView(name: "description", text: self.$model.description)

            if self.model.isCustomContent {
                TextFieldConfigurationItemView(name: "second description", text: self.$model.descriptionSecondText)
            }
        }

        OptionalEnumConfigurationItemView(
            name: "action",
            values: AwarenessCardActionType.allCases,
            selectedValue: self.$model.action
        )
    }
}

#Preview {
    AwarenessCardShowcaseConfigurationView(model: .init())
}
