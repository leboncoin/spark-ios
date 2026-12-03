//
//  RadioCardConfigurationSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting

struct RadioCardConfigurationSnapshotTests {

    // MARK: - Properties

    let scenario: RadioCardScenarioSnapshotTests

    var orientation: SelectionCardOrientation = .default
    var intent: SelectionControlsIntent = .default
    var content: RadioCardContentSnapshotTests = .default
    var selectedIndex: Int = 0
    var disabledIndexes: [Int] = []
    var isPressed: Bool = false
    var isLongText: Bool = false
    var isRadioButtonHidden: Bool = false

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
            "selectedIndex\(self.selectedIndex)",
            self.isLongText ? "isLongText" : nil,
            self.isRadioButtonHidden ? "isRadioButtonHidden" : nil,
            !self.disabledIndexes.isEmpty ? "disabledIndexes" + self.disabledIndexes.map { "\($0)" }.joined() : nil
        ]
            .compactMap { $0 }
            .joined(separator: "-")
    }

    var testName: String {
        return if let documentationName {
            "radioCard_" + documentationName
        } else {
            self.scenario.rawValue
        }
    }
}
