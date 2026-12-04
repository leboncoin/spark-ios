//
//  FileUploadDropzoneShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The Spark file upload dropzone built from a ``FileUploadDropzoneShowcaseModel``.
struct FileUploadDropzoneShowcaseComponentView: View {

    // MARK: - Properties

    let model: FileUploadDropzoneShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value
    @State private var files: [FileUpload] = []

    // MARK: - View

    var body: some View {
        self.dropzone()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func dropzone() -> some View {
        let icon = self.model.icon.map { Image(icon: $0) }
        let fileTypes = self.model.fileTypes.toUITypes

        switch (self.model.descriptionText.isEmpty, self.model.additionalText.isEmpty, self.model.isCustomContent) {
        // Without description and additional
        case (true, true, _):
            SparkFileUploadDropzone(
                icon: icon,
                files: self.$files,
                fileTypes: fileTypes,
                uploadButton: {
                    self.uploadButton()
                }
            )

        // Description text only
        case (false, true, false):
            SparkFileUploadDropzone(
                icon: icon,
                descriptionText: self.model.descriptionText,
                files: self.$files,
                fileTypes: fileTypes,
                uploadButton: {
                    self.uploadButton()
                }
            )

        // Description label only
        case (false, true, true):
            SparkFileUploadDropzone(
                icon: icon,
                files: self.$files,
                fileTypes: fileTypes,
                descriptionLabel: {
                    self.customLabel(self.model.descriptionText)
                },
                uploadButton: {
                    self.uploadButton()
                }
            )

        // Additional text only
        case (true, false, false):
            SparkFileUploadDropzone(
                icon: icon,
                additionalText: self.model.additionalText,
                files: self.$files,
                fileTypes: fileTypes,
                uploadButton: {
                    self.uploadButton()
                }
            )

        // Additional label only
        case (true, false, true):
            SparkFileUploadDropzone(
                icon: icon,
                files: self.$files,
                fileTypes: fileTypes,
                uploadButton: {
                    self.uploadButton()
                },
                additionalLabel: {
                    self.customLabel(self.model.additionalText)
                }
            )

        // Description and additional texts
        case (false, false, false):
            SparkFileUploadDropzone(
                icon: icon,
                descriptionText: self.model.descriptionText,
                additionalText: self.model.additionalText,
                files: self.$files,
                fileTypes: fileTypes,
                uploadButton: {
                    self.uploadButton()
                }
            )

        // Description and additional labels
        case (false, false, true):
            SparkFileUploadDropzone(
                icon: icon,
                files: self.$files,
                fileTypes: fileTypes,
                descriptionLabel: {
                    self.customLabel(self.model.descriptionText)
                },
                uploadButton: {
                    self.uploadButton()
                },
                additionalLabel: {
                    self.customLabel(self.model.additionalText)
                }
            )
        }
    }

    // MARK: - Subviews

    private func uploadButton() -> some View {
        SparkFileUploadButton(
            "Browse my files",
            files: self.$files,
            fileTypes: self.model.fileTypes.toUITypes
        )
    }

    private func customLabel(_ text: String) -> some View {
        Text(text)
            .italic()
            .foregroundStyle(.orange)
    }
}
