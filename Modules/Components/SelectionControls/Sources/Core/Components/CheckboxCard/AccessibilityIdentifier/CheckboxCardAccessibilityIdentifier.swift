//
//  CheckboxCardAccessibilityIdentifier.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

/// The accessibility identifiers of the ``SparkCheckboxCard`` and the ``SparkCheckboxCardGroup``.
public enum CheckboxCardAccessibilityIdentifier {

    // MARK: - Properties

    /// The checkbox card view accessibility identifier.
    public static let view = "spark-checkbox-card"
    /// The checkbox card group view accessibility identifier.
    public static let group = "spark-checkbox-card-group"

    // MARK: - Methods

    /// The accessibility identifier of the card at the index in the group.
    public static func item(at index: Int) -> String {
        return "\(self.view)-\(index)"
    }
}
