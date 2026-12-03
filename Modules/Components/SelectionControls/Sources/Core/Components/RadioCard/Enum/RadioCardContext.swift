//
//  RadioCardContext.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The rendering context of a ``SparkRadioCard`` inside a ``SparkRadioCardGroup``.
enum RadioCardContext: CaseIterable {
    /// Used only to collect the tags of the cards (hidden).
    case collecting
    /// Used to display the card.
    case renderer
}
