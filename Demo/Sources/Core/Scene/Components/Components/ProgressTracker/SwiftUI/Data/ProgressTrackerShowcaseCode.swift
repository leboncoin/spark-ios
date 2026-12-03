//
//  ProgressTrackerShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentProgressTracker

/// Build the code to implement a progress tracker from a model.
enum ProgressTrackerShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {
        case interactionState
        case useFullWidth
        case completedIndicatorImage
        case disabledPage
        case contentType
        case currentPageIndicatorImage
        case isEnabled

        // MARK: - Methods

        func code(_ model: ProgressTrackerShowcaseModel) -> String {
            return switch self {
            case .interactionState: ".interactionState(.\(model.interactionState))"
            case .useFullWidth: ".useFullWidth(\(model.useFullWidth))"
            case .completedIndicatorImage: ".completedIndicatorImage(\(Self.image(model.completedIndicatorIcon)))"
            case .disabledPage: ".disable(true, forIndex: \(model.disabledPageIndex ?? 0))"
            case .contentType: Self.contentTypeCode(model)
            case .currentPageIndicatorImage: ".currentPageIndicatorImage(\(Self.image(model.currentPageIndicatorIcon)), forIndex: \(model.currentPageIndex))"
            case .isEnabled: ".disabled(\(!model.isEnabled.value))"
            }
        }

        private static func image(_ icon: Iconography?) -> String {
            icon.map { "Image(\"\($0.rawValue)\")" } ?? "nil"
        }

        private static func contentTypeCode(_ model: ProgressTrackerShowcaseModel) -> String {
            let indexes = 0..<model.numberOfPages
            let lines: [String] = switch model.contentType {
            case .page: [".showDefaultPageNumber(true)"]
            case .none: [".showDefaultPageNumber(false)"]
            case .text: indexes.map { index in
                ".indicatorLabel(\"\(ProgressTrackerShowcaseModel.indicatorText(index))\", forIndex: \(index))"
            }
            case .icon: indexes.map { index in
                ".indicatorImage(\(Self.image(ProgressTrackerShowcaseModel.indicatorIcon)), forIndex: \(index))"
            }
            }
            return lines.joined(separator: "\n")
        }
    }

    // MARK: - Methods

    static func code(
        _ model: ProgressTrackerShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        let pages = if model.showLabel {
            "labels: [\(model.labels.map { "\"\($0)\"" }.joined(separator: ", "))]"
        } else {
            "numberOfPages: \(model.numberOfPages)"
        }

        var code = "ProgressTrackerView(\n"
        code += "    theme: theme,\n"
        code += "    intent: .\(model.intent),\n"
        code += "    variant: .\(model.variant),\n"
        code += "    size: .\(model.size),\n"
        code += "    \(pages),\n"
        code += "    orientation: .\(model.orientation),\n"
        code += "    currentPageIndex: $currentPageIndex\n"
        code += ")"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
