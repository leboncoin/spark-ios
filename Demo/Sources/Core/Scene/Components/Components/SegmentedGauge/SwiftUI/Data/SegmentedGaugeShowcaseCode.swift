//
//  SegmentedGaugeShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentSegmentedGauge

/// Build the code to implement a segmented gauge from a model.
enum SegmentedGaugeShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case type
        case segments
        case size
        case alignment
        case withMarker

        // MARK: - Methods

        func code(_ model: SegmentedGaugeShowcaseModel) -> String {
            return switch self {
            case .type: ".sparkSegmentedGaugeType(\(SegmentedGaugeShowcaseCode.typeCode(model)))"
            case .segments: ".sparkSegmentedGaugeSegments(.\(model.segments))"
            case .size: ".sparkSegmentedGaugeSize(.\(model.size))"
            case .alignment: ".sparkSegmentedGaugeAlignment(.\(model.alignment))"
            case .withMarker: ".sparkSegmentedGaugeWithMarker(\(model.withMarker))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: SegmentedGaugeShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let customLabel = { (text: String) in
            "HStack {\n            Image(systemName: \"star.fill\")\n            Text(\"\(text)\")\n        }"
        }

        var parameters = [String]()
        var titleLabel: String?
        var descriptionLabel: String?

        if model.isTitle {
            if model.isCustomTitle {
                titleLabel = customLabel(model.title)
            } else {
                parameters.append("\"\(model.title)\"")
            }
        }

        if model.isCustomDescription {
            descriptionLabel = customLabel(model.descriptionText)
        } else if parameters.isEmpty {
            parameters.append("\"\(model.descriptionText)\"")
        } else {
            parameters.append("description: \"\(model.descriptionText)\"")
        }

        if let titleLabel {
            parameters.append("titleLabel: {\n        \(titleLabel)\n    }")
        }
        if let descriptionLabel {
            parameters.append("descriptionLabel: {\n        \(descriptionLabel)\n    }")
        }

        var code = "SparkSegmentedGauge(\n"
        code += parameters.map { "    " + $0 }.joined(separator: ",\n")
        code += "\n)"

        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }

    // MARK: - Private Methods

    fileprivate static func typeCode(_ model: SegmentedGaugeShowcaseModel) -> String {
        guard model.type == .custom else {
            return ".\(model.type)"
        }

        let dim = Double(model.customOpacity) / 100
        return ".custom(level: \(model.customLevel), colorToken: theme.colors.\(self.colorTokenPath(model.customColorToken)), dim: \(dim))"
    }

    private static func colorTokenPath(_ colorToken: ColorTokens) -> String {
        return switch colorToken {
        case .accent, .accentContainer, .accentVariant: "accent.\(colorToken.rawValue)"
        case .main, .mainContainer, .mainVariant: "main.\(colorToken.rawValue)"
        case .support, .supportContainer, .supportVariant: "support.\(colorToken.rawValue)"
        case .alert, .alertContainer, .error, .errorContainer, .info, .infoContainer,
                .neutral, .neutralContainer, .success, .successContainer: "feedback.\(colorToken.rawValue)"
        }
    }
}
