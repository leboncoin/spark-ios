//
//  FileUploadButtonShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The Spark file upload button built from a ``FileUploadButtonShowcaseModel``.
struct FileUploadButtonShowcaseComponentView: View {

    // MARK: - Properties

    let model: FileUploadButtonShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value
    @State private var files: [FileUpload] = []

    // MARK: - View

    var body: some View {
        self.button()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func button() -> some View {
        switch (self.model.title.isEmpty, self.model.icon) {
        // Title and icon
        case (false, .some(let icon)):
            SparkFileUploadButton(
                self.model.title,
                image: Image(icon: icon),
                files: self.$files,
                photoTypes: self.model.photoTypes.toUITypes,
                photoSelectionBehavior: self.model.photoSelectionBehavior,
                photoMaxSelectionCount: self.model.photoMaxSelectionCount,
                fileTypes: self.model.fileTypes.toUITypes,
                fileAllowsMultipleSelection: self.model.fileAllowsMultipleSelection
            )

        // Icon only
        case (true, .some(let icon)):
            SparkFileUploadButton(
                Image(icon: icon),
                files: self.$files,
                photoTypes: self.model.photoTypes.toUITypes,
                photoSelectionBehavior: self.model.photoSelectionBehavior,
                photoMaxSelectionCount: self.model.photoMaxSelectionCount,
                fileTypes: self.model.fileTypes.toUITypes,
                fileAllowsMultipleSelection: self.model.fileAllowsMultipleSelection
            )

        // Title only
        case (_, nil):
            SparkFileUploadButton(
                self.model.title,
                files: self.$files,
                photoTypes: self.model.photoTypes.toUITypes,
                photoSelectionBehavior: self.model.photoSelectionBehavior,
                photoMaxSelectionCount: self.model.photoMaxSelectionCount,
                fileTypes: self.model.fileTypes.toUITypes,
                fileAllowsMultipleSelection: self.model.fileAllowsMultipleSelection
            )
        }
    }
}
