//
//  FileUploadPreviewShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The values used to display a file upload preview in the documentation page.
@Observable
final class FileUploadPreviewShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var isError: Bool = false
    var isProgressBar: Bool = false
    var isIndeterminate: Bool = true

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(isProgressBar: Bool) {
        self.init()
        self.isProgressBar = isProgressBar
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? FileUploadPreviewShowcaseModel else {
            return
        }

        self.isError = model.isError
        self.isProgressBar = model.isProgressBar
        self.isIndeterminate = model.isIndeterminate
    }
}
