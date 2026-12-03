//
//  FileUploadPreviewShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The configuration of the playground file upload preview.
struct FileUploadPreviewShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: FileUploadPreviewShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                FileUploadPreviewShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        ToggleConfigurationItemView(name: "is error", isOn: self.$model.isError)
        ToggleConfigurationItemView(name: "is progress bar", isOn: self.$model.isProgressBar)

        if self.model.isProgressBar {
            ToggleConfigurationItemView(name: "is indeterminate", isOn: self.$model.isIndeterminate)
        }
    }
}

#Preview {
    FileUploadPreviewShowcaseConfigurationView(model: .init())
}
