//
//  BottomSheetShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkComponentBottomSheet

/// Build the code to implement a bottom sheet from a model.
enum BottomSheetShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case presentationDetents

        // MARK: - Methods

        func code(_ model: BottomSheetShowcaseModel) -> String {
            return switch self {
            case .presentationDetents where model.contentType.isScrollView: ".presentationDetents([.medium, .maxHeight])"
            case .presentationDetents: ".presentationDetents([.height(height), .\(model.contentType.otherDetentName)])"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: BottomSheetShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var sheet: String
        if model.contentType.isScrollView {
            sheet = "ScrollView {\n    MyView()\n}"
        } else {
            sheet = "MyView()\n    .readHeight($height)"
        }

        for modifier in modifiers {
            sheet += "\n" + (model.contentType.isScrollView ? "" : "    ") + modifier.code(model)
        }

        var code = "Button(\"Show bottom sheet\") {\n"
        code += "    isPresented = true\n"
        code += "}\n"
        code += ".sheet(isPresented: $isPresented) {\n"
        code += "    " + sheet.replacingOccurrences(of: "\n", with: "\n    ") + "\n"
        code += "}\n"
        code += ".sparkTheme(theme)"

        return code
    }
}

// MARK: - Content Type

private extension BottomSheetContentType {

    var otherDetentName: String {
        return switch self.otherDetent {
        case .medium: "medium"
        default: "maxHeight"
        }
    }
}
