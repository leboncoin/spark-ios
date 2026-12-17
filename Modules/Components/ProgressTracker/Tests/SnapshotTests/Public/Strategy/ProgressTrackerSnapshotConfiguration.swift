//
//  ProgressTrackerSnapshotConfiguration.swift
//  SparkComponentProgressTrackerSnapshotTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentProgressTracker
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting

struct ProgressTrackerSnapshotConfiguration {

    // MARK: - Properties

    let scenario: ProgressTrackerSnapshotScenario

    var orientation: ProgressTrackerOrientation = .horizontal
    var intent: ProgressTrackerIntent = .support
    var variant: ProgressTrackerVariant = .tinted
    var indicatorSize: ProgressTrackerIndicatorSize = .default
    var indicator: ProgressTrackerSnapshotIndicator = .automatic
    var label: ProgressTrackerSnapshotLabel = .text
    var numberOfSteps: Int = 4
    var selectedIndex: Int = 1
    var disabledIndex: Int?
    var isSeparatorHidden: Bool = false
    var isEnabled: Bool = true

    var modes: [ComponentSnapshotTestMode] = ComponentSnapshotTestConstants.Modes.default
    var sizes: [UIContentSizeCategory] = ComponentSnapshotTestConstants.Sizes.default

    var documentationName: String?

    // MARK: - Name

    var name: String {
        guard self.documentationName == nil else {
            return ""
        }

        let parts: [String?] = [
            "\(self.orientation)",
            "\(self.intent)",
            "\(self.variant)",
            self.orientation == .vertical ? self.indicatorSize.name : nil,
            "\(self.indicator)" + "Indicator",
            "\(self.label)" + "Label",
            "\(self.numberOfSteps)" + "Steps",
            "selected" + "\(self.selectedIndex)",
            self.disabledIndex.map { "disabled" + "\($0)" },
            self.isSeparatorHidden ? "separatorHidden" : nil,
            !self.isEnabled ? "disabled" : nil
        ]

        return parts.compactMap { $0 }.joined(separator: "-")
    }

    var testName: String {
        return if let documentationName {
            "progress_tracker_" + documentationName
        } else {
            self.scenario.rawValue
        }
    }
}

// MARK: - Enum

enum ProgressTrackerSnapshotIndicator: CaseIterable {
    case automatic
    case empty
    case icon
    case text
    case custom
}

enum ProgressTrackerSnapshotLabel: CaseIterable {
    case none
    case text
    case multiline
    case custom
}

// MARK: - Extension

private extension ProgressTrackerIndicatorSize {

    var name: String {
        return switch self {
        case .small: "small"
        case .medium: "medium"
        case .large: "large"
        case .custom(let value): "custom\(Int(value))"
        }
    }
}
