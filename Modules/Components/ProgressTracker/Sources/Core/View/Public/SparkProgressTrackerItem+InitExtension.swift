//
//  SparkProgressTrackerItem+InitExtension.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

public extension SparkProgressTrackerItem {

    // MARK: - Initialization

    /// Creates a step without label.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this step.
    ///   - indicator: The content of the indicator. Default is *automatic*.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkProgressTrackerItem(tag: 1)
    /// ```
    init(
        tag: Tag,
        indicator: ProgressTrackerIndicatorContent = .default
    ) where Indicator == EmptyView, Label == EmptyView {
        self.init(
            tag: tag,
            indicatorContent: indicator,
            indicator: nil,
            label: { EmptyView() }
        )
    }

    /// Creates a step with a text label.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this step.
    ///   - indicator: The content of the indicator. Default is *automatic*.
    ///   - text: The text of the label.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkProgressTrackerItem(tag: 1, indicator: .text("A"), text: "Shipping")
    /// ```
    init(
        tag: Tag,
        indicator: ProgressTrackerIndicatorContent = .default,
        text: String
    ) where Indicator == EmptyView, Label == Text {
        self.init(
            tag: tag,
            indicatorContent: indicator,
            indicator: nil,
            label: { Text(text) }
        )
    }

    /// Creates a step with a custom label.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this step.
    ///   - indicator: The content of the indicator. Default is *automatic*.
    ///   - label: A view builder that creates the label.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkProgressTrackerItem(tag: 1) {
    ///     VStack(alignment: .leading) {
    ///         Text("Shipping")
    ///         Text("Your address")
    ///     }
    /// }
    /// ```
    init(
        tag: Tag,
        indicator: ProgressTrackerIndicatorContent = .default,
        @ViewBuilder label: @escaping () -> Label
    ) where Indicator == EmptyView {
        self.init(
            tag: tag,
            indicatorContent: indicator,
            indicator: nil,
            label: label
        )
    }

    /// Creates a step with a custom indicator and a text label.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this step.
    ///   - text: The text of the label.
    ///   - indicator: A view builder that creates the content of the indicator.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkProgressTrackerItem(tag: 1, text: "Shipping") {
    ///     Image(systemName: "shippingbox")
    /// }
    /// ```
    init(
        tag: Tag,
        text: String,
        @ViewBuilder indicator: @escaping () -> Indicator
    ) where Label == Text {
        self.init(
            tag: tag,
            indicatorContent: .default,
            indicator: indicator,
            label: { Text(text) }
        )
    }

    /// Creates a step with a custom indicator and a custom label.
    ///
    /// Use *EmptyView()* as label to display only the custom indicator.
    ///
    /// - Parameters:
    ///   - tag: A unique value that identifies this step.
    ///   - indicator: A view builder that creates the content of the indicator.
    ///   - label: A view builder that creates the label.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// SparkProgressTrackerItem(tag: 1) {
    ///     Image(systemName: "shippingbox")
    /// } label: {
    ///     Text("Shipping")
    /// }
    /// ```
    init(
        tag: Tag,
        @ViewBuilder indicator: @escaping () -> Indicator,
        @ViewBuilder label: @escaping () -> Label
    ) {
        self.init(
            tag: tag,
            indicatorContent: .default,
            indicator: indicator,
            label: label
        )
    }
}
