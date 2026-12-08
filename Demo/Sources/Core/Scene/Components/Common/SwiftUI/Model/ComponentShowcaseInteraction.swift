//
//  ComponentShowcaseInteraction.swift
//  SparkDemo
//
//  Created by robin.lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The interaction of a component displayed in a dedicated section of the documentation page.
enum ComponentShowcaseInteraction {

    /// The component triggers an action when it is tapped (button, text link, ...).
    /// A popup is displayed by the component on each tap.
    case action

    /// The component manages a selection (radio card group, checkbox group, ...).
    /// The closure returns the current selected item(s) as a text, *nil* if there is no selection.
    case selection(() -> String?)
}
