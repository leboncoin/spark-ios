//
//  SparkVProgressTracker.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// A **vertical** and **non-interactive** progress tracker
/// showing the steps of a process and the current step.
///
/// The center of each indicator is aligned with the first line of its label.
///
/// ## Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///
///     var body: some View {
///         SparkVProgressTracker(selection: 2) {
///             SparkProgressTrackerItem(tag: 1, text: "Shipping")
///             SparkProgressTrackerItem(tag: 2, text: "Payment")
///             SparkProgressTrackerItem(tag: 3, text: "Review")
///         }
///         .sparkTheme(self.theme)
///         .sparkProgressTrackerIntent(.support)
///         .sparkProgressTrackerVariant(.tinted)
///         .sparkProgressTrackerIndicatorSize(.large)
///         .sparkProgressTrackerIsSeparatorHidden(false)
///     }
/// }
/// ```
///
/// ## Rendering
///
/// ![ProgressTracker rendering.](progress_tracker_vertical.png)
///
public struct SparkVProgressTracker<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {

    // MARK: - Properties

    private let selection: SelectionValue
    private let content: () -> Content

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    @State private var items: [ProgressTrackerItemInformation] = []
    @State private var labelLineHeight: CGFloat = 0

    // MARK: - Initialization

    /// Creates a vertical and non-interactive progress tracker.
    ///
    /// - Parameters:
    ///   - selection: The tag of the current step.
    ///   - content: A closure that produces the steps. Use ``SparkProgressTrackerItem`` instances to define each step.
    public init(
        selection: SelectionValue,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.selection = selection
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        let currentIndex = self.currentIndex()

        VStack(alignment: .leading, spacing: .zero) {
            ForEach(self.items.indices, id: \.self) { index in
                if let item = self.items[safe: index] {
                    self.step(item: item, index: index, currentIndex: currentIndex)
                }
            }
        }
        .background(
            self.content()
                .hidden()
                .progressTrackerContext(.collecting)
                .onPreferenceChange(ProgressTrackerItemsPreferenceKey.self) { value in
                    self.items = value
                }
        )
        .background(self.labelLineHeightReader())
        .progressTrackerOrientation(.vertical)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier(ProgressTrackerAccessibilityIdentifier.identifier)
        .sparkVisualIdentification()
    }

    private func step(
        item: ProgressTrackerItemInformation,
        index: Int,
        currentIndex: Int?
    ) -> some View {
        let layout = self.theme.layout
        let isLast = index == self.items.count - 1
        let status = ProgressTrackerStepStatus(index: index, currentIndex: currentIndex)
        let step = ProgressTrackerStep(
            index: index,
            status: status,
            isEnabled: self.isEnabled && item.isEnabled
        )

        return HStack(alignment: .progressTrackerFirstLine, spacing: layout.labelSpacing) {
            VStack(spacing: layout.trackSpacing) {
                ZStack {
                    self.content()
                        .progressTrackerContext(.indicator)
                }
                .alignmentGuide(.progressTrackerFirstLine) { dimensions in
                    dimensions[VerticalAlignment.center]
                }

                if !isLast {
                    ProgressTrackerTrack(
                        isVisible: true,
                        isDimmed: !self.isEnabled || status != .completed
                    )
                    .padding(.bottom, layout.trackSpacing)
                }
            }

            ZStack(alignment: .topLeading) {
                self.content()
                    .progressTrackerContext(.label)
            }
            .alignmentGuide(.progressTrackerFirstLine) { _ in
                self.labelLineHeight / 2
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, isLast ? .zero : layout.labelMinSpacing)
        }
        .fixedSize(horizontal: false, vertical: true)
        .progressTrackerItemTag(item.tag)
        .progressTrackerStep(step)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier(ProgressTrackerAccessibilityIdentifier.step(forIndex: index))
        .accessibilityAddTraits(step.isSelected ? .isSelected : [])
    }

    /// Read the height of one line of the label,
    /// used to align the center of the indicator with the first line of the label.
    private func labelLineHeightReader() -> some View {
        Text(" ")
            .font(self.theme.typography.label(isSelected: false))
            .hidden()
            .accessibilityHidden(true)
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { value in
                self.labelLineHeight = value
            }
    }

    // MARK: - Methods

    private func currentIndex() -> Int? {
        self.items.firstIndex { $0.tag.base as? SelectionValue == self.selection }
    }
}
