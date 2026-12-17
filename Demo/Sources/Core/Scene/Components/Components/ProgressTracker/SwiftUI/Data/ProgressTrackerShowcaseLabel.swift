//
//  ProgressTrackerShowcaseLabel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The label displayed by the demo items.
enum ProgressTrackerShowcaseLabel: String, CaseIterable {
    case none
    case text
    case custom

    // MARK: - Methods

    /// The text of the step.
    static func text(index: Int) -> String {
        "Step \(index + 1)"
    }

    /// The description of the step (custom vertical label), with a different length for each step.
    static func description(index: Int) -> String {
        let descriptions = [
            "A short description.",
            "A longer description of the step, written on two lines to check how the step height adapts to its content.",
            "An even longer description of the step. It is written on several lines to check how the step height and the separator between the indicators are computed when the label is much taller than the indicator.",
            "Another medium description, on two lines, to check the alignment."
        ]
        return descriptions[index % descriptions.count]
    }
}
