//
//  SparkHProgressTracker.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// A **horizontal** and **interactive** progress tracker
/// showing the steps of a process and the current step.
///
/// The user can tap on the current step or on the previous steps to update the selection.
/// By default, the upcoming steps are not interactive.
/// Use ``SwiftUICore/View/sparkProgressTrackerIsUpcomingStepSelectable(_:)`` to make all the steps interactive.
///
/// - Note: The size of the indicators is always **large** (interaction on native is only recommended with this size).
///
/// ## Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 2
///
///     var body: some View {
///         SparkHProgressTracker(selection: self.$selection) {
///             SparkProgressTrackerItem(tag: 1, text: "Shipping")
///             SparkProgressTrackerItem(tag: 2, text: "Payment")
///             SparkProgressTrackerItem(tag: 3, text: "Review")
///         }
///         .sparkTheme(self.theme)
///         .sparkProgressTrackerIntent(.support)
///         .sparkProgressTrackerVariant(.tinted)
///         .sparkProgressTrackerIsSeparatorHidden(false)
///     }
/// }
/// ```
///
/// ## Rendering
///
/// ![ProgressTracker rendering.](progress_tracker_horizontal.png)
///
public struct SparkHProgressTracker<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {

    // MARK: - Properties

    @Binding private var selection: SelectionValue
    private let content: () -> Content

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.progressTrackerIsUpcomingStepSelectable) private var isUpcomingStepSelectable

    @State private var items: [ProgressTrackerItemInformation] = []
    @State private var pressedTag: AnyHashable?

    // MARK: - Initialization

    /// Creates a horizontal and interactive progress tracker.
    ///
    /// - Parameters:
    ///   - selection: A binding to a property that determines the current step.
    ///   - content: A closure that produces the steps. Use ``SparkProgressTrackerItem`` instances to define each step.
    public init(
        selection: Binding<SelectionValue>,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._selection = selection
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        let currentIndex = self.currentIndex()

        HStack(alignment: .top, spacing: .zero) {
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
        .sparkSensoryFeedback(.selection, trigger: self.selection)
        .progressTrackerOrientation(.horizontal)
        .sparkProgressTrackerIndicatorSize(.large)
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
        let status = ProgressTrackerStepStatus(index: index, currentIndex: currentIndex)
        let isEnabled = self.isEnabled && item.isEnabled
        let step = ProgressTrackerStep(
            index: index,
            status: status,
            isEnabled: isEnabled,
            isPressed: self.pressedTag == item.tag
        )

        return Button {
            self.select(item)
        } label: {
            VStack(spacing: layout.labelSpacing) {
                HStack(spacing: layout.trackSpacing) {
                    ProgressTrackerTrack(
                        isVisible: index > 0,
                        isDimmed: !self.isEnabled || status == .upcoming
                    )

                    ZStack {
                        self.content()
                            .progressTrackerContext(.indicator)
                    }

                    ProgressTrackerTrack(
                        isVisible: index < self.items.count - 1,
                        isDimmed: !self.isEnabled || status != .completed
                    )
                }

                ZStack {
                    self.content()
                        .progressTrackerContext(.label)
                }
                .padding(.horizontal, layout.labelMinSpacing / 2)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .progressTrackerItemTag(item.tag)
            .progressTrackerStep(step)
        }
        .buttonStyle(PressedButtonStyle(
            isPressed: Binding(
                get: {
                    self.pressedTag == item.tag
                }, set: { value, _ in
                    self.pressedTag = value ? item.tag : nil
                }
            )
        ))
        .disabled(!isEnabled || (status == .upcoming && !self.isUpcomingStepSelectable))
        .accessibilityIdentifier(ProgressTrackerAccessibilityIdentifier.step(forIndex: index))
        .accessibilityAddTraits(step.isSelected ? .isSelected : [])
    }

    // MARK: - Methods

    private func currentIndex() -> Int? {
        self.items.firstIndex { $0.tag.base as? SelectionValue == self.selection }
    }

    private func select(_ item: ProgressTrackerItemInformation) {
        if let value = item.tag.base as? SelectionValue, value != self.selection {
            self.selection = value
        }
    }
}
