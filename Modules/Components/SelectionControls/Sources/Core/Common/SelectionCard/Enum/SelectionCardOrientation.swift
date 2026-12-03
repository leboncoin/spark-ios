//
//  SelectionCardOrientation.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The orientation of the content of a selection card (``SparkRadioCard`` and ``SparkCheckboxCard``).
@frozen
public enum SelectionCardOrientation: String, CaseIterable {
    /// The control is on the leading side of the content. The content is leading aligned.
    case horizontal
    /// The control is above the content. The content is centered.
    case vertical

    // MARK: - Properties

    /// The default case. Equals to **.horizontal**.
    public static let `default`: Self = .horizontal
}
