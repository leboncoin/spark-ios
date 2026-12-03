//
//  CheckboxCardConfigurationSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting

struct CheckboxCardConfigurationSnapshotTests {

    // MARK: - Properties

    let scenario: CheckboxCardScenarioSnapshotTests

    var orientation: SelectionCardOrientation = .default
    var intent: SelectionControlsIntent = .default
    var content: CheckboxCardContentSnapshotTests = .default
    var selectedIndexes: [Int] = [0]
    var disabledIndexes: [Int] = []
    var isPressed: Bool = false
    var isLongText: Bool = false
    var isCheckboxHidden: Bool = false

    var modes: [ComponentSnapshotTestMode] = ComponentSnapshotTestConstants.Modes.default
    var sizes: [UIContentSizeCategory] = ComponentSnapshotTestConstants.Sizes.default

    var documentationName: String?

    // MARK: - Name

    var name: String {
        guard self.documentationName == nil else {
            return ""
        }

        return [
            "\(self.orientation)" + "Orientation",
            self.intent != .default ? "\(self.intent)" + "Intent" : nil,
            "\(self.content)" + "Content",
            self.isPressed ? "isPressed" : nil,
            "selectedIndexes" + self.selectedIndexes.map { "\($0)" }.joined(),
            self.isLongText ? "isLongText" : nil,
            self.isCheckboxHidden ? "isCheckboxHidden" : nil,
            !self.disabledIndexes.isEmpty ? "disabledIndexes" + self.disabledIndexes.map { "\($0)" }.joined() : nil
        ]
            .compactMap { $0 }
            .joined(separator: "-")
    }

    var testName: String {
        return if let documentationName {
            "checkboxCard_" + documentationName
        } else {
            self.scenario.rawValue
        }
    }
}
