//
//  FileUploadButtonShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentFileUpload

/// Build the code to implement a file upload button from a model.
enum FileUploadButtonShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case isEnabled

        // MARK: - Methods

        func code(_ model: FileUploadButtonShowcaseModel) -> String {
            return switch self {
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: FileUploadButtonShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "SparkFileUploadButton(\n"

        switch (model.title.isEmpty, model.icon) {
        case (false, .some(let icon)):
            code += "    \"\(model.title)\",\n"
            code += "    image: Image(.\(icon.rawValue)),\n"
        case (true, .some(let icon)):
            code += "    Image(.\(icon.rawValue)),\n"
        case (_, nil):
            code += "    \"\(model.title)\",\n"
        }

        code += "    files: $files,\n"
        code += "    photoTypes: \(model.photoTypes.code),\n"
        code += "    photoSelectionBehavior: .\(model.photoSelectionBehavior),\n"
        code += "    photoMaxSelectionCount: \(model.photoMaxSelectionCount),\n"
        code += "    fileTypes: \(model.fileTypes.code),\n"
        code += "    fileAllowsMultipleSelection: \(model.fileAllowsMultipleSelection)\n"
        code += ")"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}

// MARK: - Extension

extension FileUploadPhotoType {

    /// The code of the photo types.
    var code: String {
        return switch self {
        case .sparkDefault: ".sparkDefaults"
        case .none: "[]"
        default: "[.\(self.rawValue)]"
        }
    }
}

extension FileUploadFileType {

    /// The code of the file types.
    var code: String {
        return switch self {
        case .sparkDefault: ".sparkDefaults"
        case .none: "[]"
        default: "[.\(self.rawValue)]"
        }
    }
}
