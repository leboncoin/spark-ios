//
//  CheckboxCardContentSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

enum CheckboxCardContentSnapshotTests: String, CaseIterable {
    case title
    case titleAndDescription
    case titleDescriptionAndAddon
    case slot

    // MARK: - Properties

    static var `default` = Self.titleAndDescription

    var hasDescription: Bool {
        self == .titleAndDescription || self == .titleDescriptionAndAddon
    }

    var hasAddon: Bool {
        self == .titleDescriptionAndAddon
    }

    var isSlot: Bool {
        self == .slot
    }
}
