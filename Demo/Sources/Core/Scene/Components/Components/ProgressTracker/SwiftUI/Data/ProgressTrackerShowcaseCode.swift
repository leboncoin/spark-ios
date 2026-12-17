//
//  ProgressTrackerShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentProgressTracker

enum ProgressTrackerShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case intent
        case variant
        case indicatorSize
        case isSeparatorHidden
        case isEnabled

        // MARK: - Methods

        func code(_ model: ProgressTrackerShowcaseModel) -> String {
            return switch self {
            case .intent: ".sparkProgressTrackerIntent(.\(model.intent))"
            case .variant: ".sparkProgressTrackerVariant(.\(model.variant))"
            case .indicatorSize: ".sparkProgressTrackerIndicatorSize(\(model.indicatorSize.code))"
            case .isSeparatorHidden: ".sparkProgressTrackerIsSeparatorHidden(\(model.isSeparatorHidden))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ProgressTrackerShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = switch model.orientation {
        case .horizontal: "SparkHProgressTracker(selection: $selection) {\n"
        case .vertical: "SparkVProgressTracker(selection: selection) {\n"
        }

        for index in 0..<model.numberOfSteps {
            code += Self.itemCode(model, index: index)
                .split(separator: "\n")
                .map { "    " + $0 }
                .joined(separator: "\n") + "\n"
        }

        code += "}"
        code += "\n.sparkTheme(theme)"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }

    // MARK: - Private Methods

    private static func itemCode(_ model: ProgressTrackerShowcaseModel, index: Int) -> String {
        let text = "\"\(ProgressTrackerShowcaseLabel.text(index: index))\""
        let indicator = Self.indicatorCode(model.indicator, index: index).map { ", indicator: \($0)" } ?? ""
        let customIndicator = "Image(systemName: \"star\")"
        let customLabel = switch model.orientation {
        case .horizontal:
            "Text(\(text))\n        .italic()\n        .underline()"
        case .vertical:
            "SparkVStack(alignment: .leading, spacing: theme.layout.spacing.small) {\n        Text(\(text))\n            .bold()\n        Text(\"\(ProgressTrackerShowcaseLabel.description(index: index))\")\n            .font(.body)\n        Image(systemName: \"photo\")\n    }"
        }
        let disabled = model.disabledStep == index ? "\n.disabled(true)" : ""

        let code = switch (model.indicator, model.label) {
        case (.custom, .none):
            "SparkProgressTrackerItem(tag: \(index)) {\n    \(customIndicator)\n} label: {\n    EmptyView()\n}"
        case (.custom, .text):
            "SparkProgressTrackerItem(tag: \(index), text: \(text)) {\n    \(customIndicator)\n}"
        case (.custom, .custom):
            "SparkProgressTrackerItem(tag: \(index)) {\n    \(customIndicator)\n} label: {\n    \(customLabel)\n}"
        case (_, .none):
            "SparkProgressTrackerItem(tag: \(index)\(indicator))"
        case (_, .text):
            "SparkProgressTrackerItem(tag: \(index)\(indicator), text: \(text))"
        case (_, .custom):
            "SparkProgressTrackerItem(tag: \(index)\(indicator)) {\n    \(customLabel)\n}"
        }

        return code + disabled
    }

    private static func indicatorCode(_ indicator: ProgressTrackerShowcaseIndicator, index: Int) -> String? {
        return switch indicator {
        case .automatic, .custom: nil
        case .empty: ".empty"
        case .icon: ".icon(Image(\"starFill\"))"
        case .text: ".text(\"\(ProgressTrackerShowcaseIndicator.text(index: index))\")"
        }
    }
}
