//
//  FileUploadButtonShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The configuration of the playground file upload button.
struct FileUploadButtonShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: FileUploadButtonShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                FileUploadButtonShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            },
            otherSectionItemsView: {
                self.filesItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        TextFieldConfigurationItemView(name: "title", text: self.$model.title)
        OptionalEnumConfigurationItemView(
            name: "icon",
            values: Iconography.allCases,
            selectedValue: self.$model.icon
        )
    }

    @ViewBuilder
    private func filesItemsView() -> some View {
        Section("Photos") {
            EnumConfigurationItemView(
                name: "photo types",
                values: FileUploadPhotoType.allCases,
                selectedValue: self.$model.photoTypes
            )
            EnumConfigurationItemView(
                name: "photo selection behavior",
                values: FileUploadPhotoSelectionBehavior.allCases,
                selectedValue: self.$model.photoSelectionBehavior
            )
            StepperConfigurationItemView(
                name: "photo max selection count",
                value: self.$model.photoMaxSelectionCount,
                bounds: 0...10
            )
        }

        Section("Files") {
            EnumConfigurationItemView(
                name: "file types",
                values: FileUploadFileType.allCases,
                selectedValue: self.$model.fileTypes
            )
            ToggleConfigurationItemView(
                name: "file allows multiple selection",
                isOn: self.$model.fileAllowsMultipleSelection
            )
        }
    }
}

#Preview {
    FileUploadButtonShowcaseConfigurationView(model: .init())
}
