//
//  BottomSheetShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkComponentBottomSheet

/// The configuration of the playground bottom sheet.
struct BottomSheetShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: BottomSheetShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                BottomSheetShowcaseComponentView(model: self.model)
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
            name: "content",
            values: BottomSheetContentType.allCases,
            selectedValue: self.$model.contentType
        )
    }
}

#Preview {
    BottomSheetShowcaseConfigurationView(model: .init())
}
