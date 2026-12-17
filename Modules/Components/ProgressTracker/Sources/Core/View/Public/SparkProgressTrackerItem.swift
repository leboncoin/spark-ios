//
//  SparkProgressTrackerItem.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A step of the ``SparkHProgressTracker`` or the ``SparkVProgressTracker``.
///
/// Each step is identified by a unique **tag** and is composed of:
/// - an **indicator**: the content of the specification (see ``ProgressTrackerIndicatorContent``)
/// or a custom view,
/// - an optional **label**: a text or a custom view.
///
/// ## Example of usage
///
/// ```swift
/// SparkHProgressTracker(selection: self.$selection) {
///     SparkProgressTrackerItem(tag: 1, text: "Shipping")
///     SparkProgressTrackerItem(tag: 2, indicator: .icon(Image(systemName: "creditcard")), text: "Payment")
///     SparkProgressTrackerItem(tag: 3) {
///         Image(systemName: "star")
///     } label: {
///         Text("Review")
///     }
/// }
/// ```
///
/// To disable a step, use the `.disabled(true)` modifier on the item.
public struct SparkProgressTrackerItem<Tag, Indicator, Label>: View where Tag: Hashable, Indicator: View, Label: View {

    // MARK: - Properties

    private let tag: Tag
    private let indicatorContent: ProgressTrackerIndicatorContent
    private let indicator: (() -> Indicator)?
    private let label: () -> Label

    @Environment(\.progressTrackerContext) private var context
    @Environment(\.progressTrackerItemTag) private var itemTag
    @Environment(\.isEnabled) private var isEnabled

    // MARK: - Initialization

    init(
        tag: Tag,
        indicatorContent: ProgressTrackerIndicatorContent,
        indicator: (() -> Indicator)?,
        label: @escaping () -> Label
    ) {
        self.tag = tag
        self.indicatorContent = indicatorContent
        self.indicator = indicator
        self.label = label
    }

    // MARK: - View

    public var body: some View {
        switch self.context {
        case .collecting:
            // Used only to collect the list of items on the progress tracker
            Rectangle()
                .hidden()
                .preference(
                    key: ProgressTrackerItemsPreferenceKey.self,
                    value: [.init(tag: AnyHashable(self.tag), isEnabled: self.isEnabled)]
                )

        case .indicator:
            if self.isItem() {
                ProgressTrackerIndicator(
                    content: self.indicatorContent,
                    slot: self.indicator
                )
            }

        case .label:
            if self.isItem() {
                self.label()
                    .progressTrackerLabel()
            }
        }
    }

    // MARK: - Methods

    private func isItem() -> Bool {
        self.itemTag?.base as? Tag == self.tag
    }
}
