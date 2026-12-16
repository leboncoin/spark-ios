//
//  SparkFormFieldCounter.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The counter of the ``SparkFormField``, displayed as **value/limit** (e.g. *12/100*).
///
/// Use it in the counter slot of the ``SparkFormField``:
/// ```swift
/// SparkFormField(
///     title: "Title",
///     counter: {
///         SparkFormFieldCounter(value: self.text.count, limit: 100)
///     },
///     content: {
///         TextField("Placeholder", text: self.$text)
///     }
/// )
/// ```
///
/// The style (font, color) is set by the ``SparkFormField``.
public struct SparkFormFieldCounter: View {

    // MARK: - Properties

    let value: Int
    let limit: Int

    var text: String {
        return "\(self.value)/\(self.limit)"
    }

    var accessibilityText: String {
        return .accessibilityLabelCounter(
            value: self.value,
            limit: self.limit
        )
    }

    // MARK: - Initialization

    /// Create a counter for the ``SparkFormField``.
    ///
    /// - Parameters:
    ///   - value: The current value (e.g. the number of characters).
    ///   - limit: The maximum value.
    public init(value: Int, limit: Int) {
        self.value = value
        self.limit = limit
    }

    // MARK: - View

    public var body: some View {
        Text(self.text)
            .accessibilityLabel(self.accessibilityText)
    }
}
