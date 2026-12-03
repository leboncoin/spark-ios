//
//  RadioCardAccessibilityIdentifier.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

/// The accessibility identifiers of the ``SparkRadioCard`` and the ``SparkRadioCardGroup``.
public enum RadioCardAccessibilityIdentifier {

    // MARK: - Properties

    /// The radio card view accessibility identifier.
    public static let view = "spark-radio-card"
    /// The radio card group view accessibility identifier.
    public static let group = "spark-radio-card-group"

    // MARK: - Methods

    /// The accessibility identifier of the card at the index in the group.
    public static func item(at index: Int) -> String {
        return "\(self.view)-\(index)"
    }
}
