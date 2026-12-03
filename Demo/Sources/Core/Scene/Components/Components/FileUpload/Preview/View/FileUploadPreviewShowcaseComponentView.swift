//
//  FileUploadPreviewShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload
@_spi(SI_SPI) import SparkComponentProgressBar

/// The Spark file upload preview built from a ``FileUploadPreviewShowcaseModel``.
struct FileUploadPreviewShowcaseComponentView: View {

    // MARK: - Properties

    let model: FileUploadPreviewShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.preview()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("FileUploadPreview"), showAlert: self.$isAlertPresented)
    }

    @ViewBuilder
    private func preview() -> some View {
        let file: FileUpload = self.model.isError ? .errorMock : .mock

        switch (self.model.isProgressBar, self.model.isIndeterminate) {
        // Without progress
        case (false, _):
            SparkFileUploadPreview(
                file: file,
                removeAction: { self.isAlertPresented = true }
            )

        // With indeterminate progress bar
        case (true, true):
            SparkFileUploadPreview(
                file: file,
                progressContent: {
                    SparkProgressBarIndeterminate(isAnimated: true)
                },
                removeAction: { self.isAlertPresented = true }
            )

        // With progress bar
        case (true, false):
            SparkFileUploadPreview(
                file: file,
                progressContent: {
                    SparkProgressBar(value: 0.75)
                },
                removeAction: { self.isAlertPresented = true }
            )
        }
    }
}
