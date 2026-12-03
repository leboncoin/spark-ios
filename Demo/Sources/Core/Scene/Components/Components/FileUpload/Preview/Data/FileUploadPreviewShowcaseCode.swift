//
//  FileUploadPreviewShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentFileUpload

/// Build the code to implement a file upload preview from a model.
enum FileUploadPreviewShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case isEnabled

        // MARK: - Methods

        func code(_ model: FileUploadPreviewShowcaseModel) -> String {
            return switch self {
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: FileUploadPreviewShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkFileUploadPreview(\n"
        code += "    file: \(model.isError ? "myFailedFile" : "myFile"),\n"

        switch (model.isProgressBar, model.isIndeterminate) {
        case (false, _):
            break
        case (true, true):
            code += "    progressContent: {\n"
            code += "        SparkProgressBarIndeterminate(isAnimated: true)\n"
            code += "    },\n"
        case (true, false):
            code += "    progressContent: {\n"
            code += "        SparkProgressBar(value: 0.75)\n"
            code += "    },\n"
        }

        code += "    removeAction: {}\n"
        code += ")"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
