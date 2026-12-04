//
//  FileUploadButtonShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The values used to display a file upload button in the documentation page.
@Observable
final class FileUploadButtonShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var title: String = "Upload file"
    var icon: Iconography? = .export
    var photoTypes: FileUploadPhotoType = .sparkDefault
    var photoSelectionBehavior: FileUploadPhotoSelectionBehavior = .default
    var photoMaxSelectionCount: Int = 5
    var fileTypes: FileUploadFileType = .sparkDefault
    var fileAllowsMultipleSelection: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? FileUploadButtonShowcaseModel else {
            return
        }

        self.title = model.title
        self.icon = model.icon
        self.photoTypes = model.photoTypes
        self.photoSelectionBehavior = model.photoSelectionBehavior
        self.photoMaxSelectionCount = model.photoMaxSelectionCount
        self.fileTypes = model.fileTypes
        self.fileAllowsMultipleSelection = model.fileAllowsMultipleSelection
    }
}
