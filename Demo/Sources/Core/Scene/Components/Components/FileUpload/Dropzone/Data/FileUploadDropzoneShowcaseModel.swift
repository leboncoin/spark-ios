//
//  FileUploadDropzoneShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The values used to display a file upload dropzone in the documentation page.
@Observable
final class FileUploadDropzoneShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var icon: Iconography? = .export
    var descriptionText: String = "Drag and drop a file or"
    var additionalText: String = "all files up to 5MB"
    var isCustomContent: Bool = false
    var fileTypes: FileUploadFileType = .sparkDefault

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? FileUploadDropzoneShowcaseModel else {
            return
        }

        self.icon = model.icon
        self.descriptionText = model.descriptionText
        self.additionalText = model.additionalText
        self.isCustomContent = model.isCustomContent
        self.fileTypes = model.fileTypes
    }
}
