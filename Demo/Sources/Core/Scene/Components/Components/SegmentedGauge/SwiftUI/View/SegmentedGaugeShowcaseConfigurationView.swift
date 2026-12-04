//
//  SegmentedGaugeShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedGauge

/// The configuration of the playground segmented gauge.
struct SegmentedGaugeShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: SegmentedGaugeShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                SegmentedGaugeShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            },
            otherSectionItemsView: {
                self.typeItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "segments",
            values: SegmentedGaugeSegments.allCases,
            selectedValue: self.$model.segments
        )
        EnumConfigurationItemView(
            name: "size",
            values: SegmentedGaugeSize.allCases,
            selectedValue: self.$model.size
        )
        EnumConfigurationItemView(
            name: "alignment",
            values: SegmentedGaugeAlignment.allCases,
            selectedValue: self.$model.alignment
        )
        ToggleConfigurationItemView(name: "with marker", isOn: self.$model.withMarker)
        ToggleConfigurationItemView(name: "is title", isOn: self.$model.isTitle)

        if self.model.isTitle {
            TextFieldConfigurationItemView(name: "title", text: self.$model.title)
            ToggleConfigurationItemView(name: "is custom title", isOn: self.$model.isCustomTitle)
        }

        TextFieldConfigurationItemView(name: "description", text: self.$model.descriptionText)
        ToggleConfigurationItemView(name: "is custom description", isOn: self.$model.isCustomDescription)
    }

    @ViewBuilder
    private func typeItemsView() -> some View {
        EnumConfigurationItemView(
            name: "type",
            values: SegmentedGaugeDemoType.allCases,
            selectedValue: self.$model.type
        )

        if self.model.type == .custom {
            StepperConfigurationItemView(
                name: "level",
                value: self.$model.customLevel,
                bounds: 0...5
            )
            ColorTokensConfigurationItemView(selectedValue: self.$model.customColorToken)
            StepperConfigurationItemView(
                name: "opacity",
                value: self.$model.customOpacity,
                bounds: 0...100,
                step: 10
            )
        }
    }
}

#Preview {
    SegmentedGaugeShowcaseConfigurationView(model: .init())
}
