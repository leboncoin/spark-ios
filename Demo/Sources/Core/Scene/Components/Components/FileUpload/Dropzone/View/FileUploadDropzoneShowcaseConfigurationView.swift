//
//  FileUploadDropzoneShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The configuration of the playground file upload dropzone.
struct FileUploadDropzoneShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: FileUploadDropzoneShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                FileUploadDropzoneShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
        TextFieldConfigurationItemView(
            name: "description",
            text: self.$model.descriptionText,
            orientation: .vertical
        )
        TextFieldConfigurationItemView(
            name: "additional",
            text: self.$model.additionalText,
            orientation: .vertical
        )

        if !self.model.descriptionText.isEmpty || !self.model.additionalText.isEmpty {
            ToggleConfigurationItemView(name: "is custom content", isOn: self.$model.isCustomContent)
        }

        EnumConfigurationItemView(
            name: "file types",
            values: FileUploadFileType.allCases,
            selectedValue: self.$model.fileTypes
        )
    }
}

#Preview {
    FileUploadDropzoneShowcaseConfigurationView(model: .init())
}
