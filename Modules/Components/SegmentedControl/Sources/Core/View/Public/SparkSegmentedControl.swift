//
//  SparkSegmentedControl.swift
//  SparkComponentSegmentedControl
//
//  Created by robin.lemaire on 24/06/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkTheming
@_spi(SI_SPI) import SparkCommon

/// A Spark Segmented control provides closely related choices that affect an object, state, or view.
///
/// The Segmented Control displays individual segments for each option and supports 2 to 8 segments configurations.
///
/// ## Example of usage
///
/// ### Default (with text)
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             SparkSegmentedControlItem(tag: 0, text: "Day")
///             SparkSegmentedControlItem(tag: 1, text: "Week")
///             SparkSegmentedControlItem(tag: 2, text: "Month")
///         }
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### With Icons
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             SparkSegmentedControlItem(tag: 0, icon: Image(systemName: "house"))
///             SparkSegmentedControlItem(tag: 1, icon: Image(systemName: "star"))
///             SparkSegmentedControlItem(tag: 2, icon: Image(systemName: "person"))
///         }
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### With Text and Icons
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             SparkSegmentedControlItem(tag: 0, text: "Home", icon: Image(systemName: "house"))
///             SparkSegmentedControlItem(tag: 1, text: "Favorites", icon: Image(systemName: "star"))
///             SparkSegmentedControlItem(tag: 2, text: "Profile", icon: Image(systemName: "person"))
///         }
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### With Custom Label
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             SparkSegmentedControlItem(tag: 0) {
///                 Text("Custom")
///             }
///             SparkSegmentedControlItem(tag: 1) {
///                 HStack {
///                     Image(systemName: "star")
///                     Text("Special")
///                 }
///             }
///         }
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### Disabled State
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             SparkSegmentedControlItem(tag: 0, text: "Day")
///             SparkSegmentedControlItem(tag: 1, text: "Week")
///             SparkSegmentedControlItem(tag: 2, text: "Month")
///         }
///         .sparkTheme(self.theme)
///         .disabled(true)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **rowLength** : ``sparkSegmentedControlRowLength(_:)`` (View extension)
///
/// > If these values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Row Length
///
/// The **rowLength** (set with ``sparkSegmentedControlRowLength(_:)``, default *4*) is the maximum number of items per line.
///
/// The items are displayed following these rules :
/// - If the **rowLength** is **0**, all items are displayed on a single line.
/// - If the number of items is **lower than or equal to** the **rowLength**, all items are displayed on a single line.
/// - Otherwise, the number of lines is the minimum needed to respect the **rowLength**,
/// and the items are **balanced** between these lines (the first lines can contain one more item than the last ones).
///
/// | Items | Row Length | Result |
/// |:---:|:---:|:---:|
/// | 8 | 0 | 8 |
/// | 4 | 4 | 4 |
/// | 5 | 4 | 3 + 2 |
/// | 6 | 4 | 3 + 3 |
/// | 7 | 4 | 4 + 3 |
/// | 8 | 4 | 4 + 4 |
/// | 9 | 4 | 3 + 3 + 3 |
/// | 3 | 2 | 2 + 1 |
///
/// ### Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var selection = 0
///
///     var body: some View {
///         SparkSegmentedControl(selection: self.$selection) {
///             ForEach(0..<6, id: \.self) { index in
///                 SparkSegmentedControlItem(tag: index, text: "Item \(index)")
///             }
///         }
///         .sparkSegmentedControlRowLength(3)
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ## Accessibility
///
/// By default, VoiceOver reads in order:
/// - The segment label
/// - The current position (e.g., "1 of 3")
/// - The selection state
///
/// On accessibility sizes, a **long press gesture** will show an accessibility list view for easier navigation.
///
/// ## Rendering
///
/// ### Content Types
///
/// | Text | Icons | Text and Icons | Label |
/// |:---:|:---:|:---:|:---:|
/// | ![SegmentedControl rendering with text.](segmentedcontrol_texts.png) | ![SegmentedControl rendering with icons.](segmentedcontrol_icons.png) | ![SegmentedControl rendering with text and icons.](segmentedcontrol_icons_and_texts.png) | ![SegmentedControl rendering with label.](segmentedcontrol_label.png) |
///
/// ### Segment Count
///
/// | 3 items | 6 items | 7 items |
/// |:---:|:---:|:---:|
/// | ![SegmentedControl rendering with 3 items.](segmentedcontrol_three_items.png) | ![SegmentedControl rendering with 6 items.](segmentedcontrol_six_items.png) | ![SegmentedControl rendering with 7 items.](segmentedcontrol_seven_items.png) |
///
public struct SparkSegmentedControl<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {

    // MARK: - Properties

    @Binding private var selection: SelectionValue
    private var content: () -> Content

    @Environment(\.theme) private var theme
    @Environment(\.segmentedControlRowLength) private var rowLength

    @State private var tags: [[AnyHashable]] = []
    @State private var flattedTags: [AnyHashable] = []
    @State private var disabledTags: Set<AnyHashable> = []

    @State private var pressedId: AnyHashable?

    @State private var showAccessibilityList = false
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.accessibilityReduceMotion) private var isReduceMotionEnabled

    @State private var itemFrames: [AnyHashable: CGRect] = [:]
    @State private var dragLocation: CGPoint?
    @State private var isDragStartedOnSelection: Bool?

    private static var coordinateSpaceName: String { "spark-segmented-control" }

    private var selectedTag: AnyHashable? {
        self.flattedTags.first { $0.base as? SelectionValue == self.selection }
    }

    // MARK: - Initialization

    /// Create a segmented control to switch between multiple segments.
    ///
    /// - Parameters:
    ///   - selection: The binding value that determines the currently-selected segment.
    ///   - content: A view builder closure that produces the content of the segmented control. Use ``SparkSegmentedControlItem`` instances to define each segment.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var selection = 0
    ///
    ///     var body: some View {
    ///         SparkSegmentedControl(selection: self.$selection) {
    ///             SparkSegmentedControlItem(tag: 0, text: "Day")
    ///             SparkSegmentedControlItem(tag: 1, text: "Week")
    ///             SparkSegmentedControlItem(tag: 2, text: "Month")
    ///         }
    ///         .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    ///
    /// ## Rendering
    ///
    /// ![SegmentedControl rendering with text.](segmentedcontrol_texts.png)
    ///
    public init(
        selection: Binding<SelectionValue>,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._selection = selection
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        VStack(spacing: .zero) {

            ForEach(Array(self.tags.enumerated()), id: \.offset) { rowIndex, tags in
                HStack(spacing: self.theme.layout.spacing) {

                    ForEach(Array(tags.enumerated()), id: \.offset) { columnIndex, tag in

                        let isSelected = self.selection == tag.base as? SelectionValue

                        self.itemButton(
                            tag: tag,
                            isSelected: isSelected
                        )
                        .anchorPreference(
                            key: SegmentedControlItemFramesPreferenceKey.self,
                            value: .bounds
                        ) { [tag: $0] }
                        .padding(.vertical, self.theme.layout.padding)
                        .id(tag)

                        // Vertical Separator
                        if SegmentedControlGrid.isVerticalSeparator(
                            tags: self.tags.count,
                            horizontalTags: tags.count,
                            columnIndex: columnIndex
                        ) {
                            Rectangle()
                                .fill(self.theme.colors.separator)
                                .frame(
                                    width: self.theme.size.separatorWidth,
                                    height: self.theme.size.separatorHeight
                                )
                        }
                    }
                }
                .padding(.horizontal, self.theme.layout.padding)

                // Horizontal Separator
                if SegmentedControlGrid.isHorizontalSeparator(
                    rows: self.tags.count,
                    rowIndex: rowIndex
                ) {
                    Rectangle()
                        .fill(self.theme.colors.separator)
                        .frame(height: self.theme.size.separatorWidth)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .coordinateSpace(.named(Self.coordinateSpaceName))
        // The anchors are resolved at render time, so the indicator always matches the laid out items.
        .backgroundPreferenceValue(SegmentedControlItemFramesPreferenceKey.self) { anchors in
            GeometryReader { proxy in
                let frames = anchors.mapValues { proxy[$0] }

                self.indicator(frames: frames)
                    .onAppear {
                        self.itemFrames = frames
                    }
                    .onChange(of: frames) { _, newValue in
                        self.itemFrames = newValue
                    }
            }
        }
        .highPriorityGesture(
            self.dragGesture(),
            // On accessibility sizes, the buttons gestures (with the long press) are kept.
            including: self.dynamicTypeSize.isAccessibilitySize ? .subviews : .all
        )
        .segmentedControlBackground()
        .segmentedControlBorder()
        .segmentedControlFrame()
        .sparkSensoryFeedback(.selection, trigger: self.selection)
        .segmentedControlOpacity()
        .background(
            self.content()
                .hidden()
                .segmentedControlContext(.collecting)
                .onPreferenceChange(SegmentedControlTagsPreferenceKey.self) { value in
                    self.flattedTags = value
                    self.tags = SegmentedControlGrid.rows(from: value, rowLength: self.rowLength)
                }
                .onPreferenceChange(SegmentedControlDisabledPreferenceKey.self) { value in
                    self.disabledTags = value
                }
        )
        .popover(isPresented: self.$showAccessibilityList, content: {
            self.accessibilityPopoverContent()
        })
        .accessibilityIdentifier(SegmentedControlAccessibilityIdentifier.view)
        .dynamicTypeSize(.large)
        .sparkVisualIdentification()
        .id("spark-segmented-control-\(self.rowLength)")
    }

    // MARK: - Indicator

    @ViewBuilder
    private func indicator(frames: [AnyHashable: CGRect]) -> some View {
        if let frame = self.indicatorFrame(frames: frames) {
            Rectangle()
                .fill(self.theme.colors.selectedItemBackground)
                .segmentedControlSelectedItemBorder()
                .frame(width: frame.width, height: frame.height)
                .scaleEffect(self.theme.scaleEffect.indicator(isDragging: self.dragLocation != nil))
                .offset(x: frame.minX, y: frame.minY)
                // With Reduce Motion, the indicator doesn't slide: a new indicator fades in on the selected item.
                .id(self.isReduceMotionEnabled ? self.selectedTag : nil)
                .transition(.opacity)
        }
    }

    private func indicatorFrame(frames: [AnyHashable: CGRect]) -> CGRect? {
        SegmentedControlIndicator.frame(
            selectedTag: self.selectedTag,
            dragLocation: self.dragLocation,
            rows: self.tags,
            frames: frames
        )
    }

    private func tag(at location: CGPoint) -> AnyHashable? {
        SegmentedControlIndicator.tag(
            at: location,
            tags: self.flattedTags,
            frames: self.itemFrames
        )
    }

    // MARK: - Gesture

    /// Like the native component:
    /// - a press on the selected item lifts the indicator, which follows the finger,
    /// - a press on another item highlights it,
    /// - on release, the hovered item is selected and the indicator springs to it.
    private func dragGesture() -> some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(Self.coordinateSpaceName))
            .onChanged { value in
                if self.isDragStartedOnSelection == nil {
                    self.isDragStartedOnSelection = !self.isReduceMotionEnabled &&
                        self.tag(at: value.startLocation) == self.selectedTag
                }

                if self.isDragStartedOnSelection == true {
                    withAnimation(self.dragLocation == nil ? self.theme.animation.selection : self.theme.animation.drag) {
                        self.dragLocation = value.location
                    }
                } else {
                    let hoveredTag = self.tag(at: value.location)
                    let pressedTag = hoveredTag.flatMap { self.disabledTags.contains($0) ? nil : $0 }
                    if self.pressedId != pressedTag {
                        self.pressedId = pressedTag
                    }
                }
            }
            .onEnded { value in
                let hoveredTag = self.tag(at: value.location)

                self.pressedId = nil
                self.isDragStartedOnSelection = nil
                withAnimation(self.theme.animation.selection(isReduceMotionEnabled: self.isReduceMotionEnabled)) {
                    self.dragLocation = nil

                    if !self.showAccessibilityList,
                       let hoveredTag,
                       !self.disabledTags.contains(hoveredTag),
                       let tagValue = hoveredTag.base as? SelectionValue,
                       self.selection != tagValue {
                        self.selection = tagValue
                    }
                }
            }
    }

    // MARK: - Item

    private func itemButton(
        tag: AnyHashable,
        isSelected: Bool
    ) -> some View {
        let index = self.flattedTags.firstIndex(of: tag) ?? -1

        return Button {
            withAnimation(self.theme.animation.selection(isReduceMotionEnabled: self.isReduceMotionEnabled)) {
                if !self.showAccessibilityList,
                   let tagValue = tag.base as? SelectionValue,
                   self.selection != tagValue {
                    self.selection = tagValue
                }
            }
        } label: {
            self.content()
                .segmentedControlItemIsSelected(isSelected)
                .segmentedControlItemIsPressed(self.pressedId == tag)
                .segmentedControlContext(.renderer)
                .segmentedControlItemTag(tag)
        }
        .buttonStyle(PressedButtonStyle(
            isPressed: Binding(
                get: {
                    self.pressedId == tag
                }, set: { value, _ in
                    self.pressedId = value ? tag : nil
                }
            )
        ))
        .simultaneousGesture(
            LongPressGesture(minimumDuration: 0.5)
                .onEnded { _ in
                    self.showAccessibilityList = true
                    self.pressedId = nil
                },
            isEnabled: self.dynamicTypeSize.isAccessibilitySize
        )
        .disabled(self.disabledTags.contains(tag))
        .segmentedControlItemCornerRadius()
        .accessibilityIdentifier(SegmentedControlAccessibilityIdentifier.item(at: index))
        .accessibilityValue(String.accessibilityLabel(
            index: index,
            count: self.flattedTags.indices.count
        ))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func accessibilityPopoverContent() -> some View {
        ScrollView {
            VStack {
                ForEach(Array(self.flattedTags.enumerated()), id: \.offset) { index, tag in

                    let isSelected = self.selection == tag.base as? SelectionValue

                    Button {
                        withAnimation(self.theme.animation.selection(isReduceMotionEnabled: self.isReduceMotionEnabled)) {
                            if let tagValue = tag.base as? SelectionValue,
                               self.selection != tagValue {
                                self.selection = tagValue
                            }
                        }
                        self.showAccessibilityList = false
                    } label: {
                        self.content()
                            .segmentedControlContext(.accessibilityRenderer)
                            .segmentedControlItemTag(tag)
                    }
                    .disabled(self.disabledTags.contains(tag))
                    .segmentedControlAccessibilityItem(isSelected: isSelected)
                    .clipShape(Capsule())
                    .accessibilityValue(String.accessibilityLabel(
                        index: index,
                        count: self.flattedTags.indices.count
                    ))
                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                }
            }
            .padding(.vertical, self.theme.layout.accessibilityVerticalPadding)
        }
        .padding(.horizontal, self.theme.layout.accessibilityHorizontalPadding)
        .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
        .scrollIndicators(.hidden)
        .presentationCompactAdaptation(.popover)
    }
}
