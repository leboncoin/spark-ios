//
//  FileUploadDropzoneShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentFileUpload

/// Build the code to implement a file upload dropzone from a model.
enum FileUploadDropzoneShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case isEnabled

        // MARK: - Methods

        func code(_ model: FileUploadDropzoneShowcaseModel) -> String {
            return switch self {
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: FileUploadDropzoneShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let isDescription = !model.descriptionText.isEmpty
        let isAdditional = !model.additionalText.isEmpty

        var code = "SparkFileUploadDropzone(\n"
        if let icon = model.icon {
            code += "    icon: Image(.\(icon.rawValue)),\n"
        }
        if !model.isCustomContent && isDescription {
            code += "    descriptionText: \"\(model.descriptionText)\",\n"
        }
        if !model.isCustomContent && isAdditional {
            code += "    additionalText: \"\(model.additionalText)\",\n"
        }
        code += "    files: $files,\n"
        code += "    fileTypes: \(model.fileTypes.code)"

        var closures = [String]()
        if model.isCustomContent && isDescription {
            closures.append("descriptionLabel: {\n        MyDescriptionView()\n    }")
        }
        closures.append("uploadButton: {\n        SparkFileUploadButton(\"Browse my files\", files: $files)\n    }")
        if model.isCustomContent && isAdditional {
            closures.append("additionalLabel: {\n        MyAdditionalView()\n    }")
        }

        for closure in closures {
            code += ",\n    " + closure
        }

        code += "\n)"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
