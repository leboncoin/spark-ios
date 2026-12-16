//
//  SparkFormField.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// The **Spark** FormField provides context to your form elements easily.
///
/// ## Context
///
/// FormField unifies the way to show a title, a required marker, a description,
/// a clear button, a helper message and a counter around any input/field component.
///
/// The contents (title, description, helper, counter) are set either all with **Strings**
/// or all with **custom views** (slots):
/// it is not possible to mix Strings and slots in the same init.
/// The counter **must be** a ``SparkFormFieldCounter`` (other views are not supported).
/// The styles (font, color, opacity) of the form field are applied on the custom views.
///
/// ## Example of usage
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State var text: String = ""
///
///     var body: some View {
///         SparkFormField(
///             title: "Email",
///             description: "Used to send you the confirmation.",
///             helper: "Please provide a valid email.",
///             counter: SparkFormFieldCounter(value: self.text.count, limit: 100),
///             clearAction: { self.text = "" }
///         ) {
///             TextField("Email", text: self.$text)
///         }
///         .sparkTheme(self.theme)
///         .sparkFormFieldState(.error)
///         .sparkFormFieldIsRequired(true)
///         .sparkFormFieldRequiredStyle(.text)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **state** : ``sparkFormFieldState(_:)`` (View extension)
/// - **isRequired** : ``sparkFormFieldIsRequired(_:)`` (View extension)
/// - **requiredStyle** : ``sparkFormFieldRequiredStyle(_:)`` (View extension)
/// - **isEnabled** : the native *disabled(_:)* modifier dims the texts.
///
/// > If theses values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Accessibility
///
/// The title and the required marker are combined. The required marker is read with
/// the localized **Mandatory** / **Obligatoire** value. The clear button is read **Clear** / **Effacer**.
/// To override the accessibility of a content, use the slot inits and set the accessibility on your view.
///
/// ## Rendering
///
/// With a title and description
/// ![FormField rendering with a title and a description.](component.png)
///
/// With a title and helper
/// ![FormField rendering with a title and a helper.](component_helper.png)
///
/// With a counter
/// ![FormField rendering with a counter.](component_counter.png)
///
/// With a clear button
/// ![FormField rendering with a clear button.](component_clear_button.png)
///
/// With all the addons (title, required marker, description, clear button, helper and counter)
/// ![FormField rendering with all the addons.](component_full.png)
///
public struct SparkFormField<Title: View, Description: View, Helper: View, Counter: View, Content: View>: View {

    // MARK: - Private Properties

    private let title: Title
    private let description: Description
    private let helper: Helper
    private let counter: Counter
    private let content: Content
    private let clearAction: (@MainActor () -> Void)?

    @Environment(\.theme) private var theme
    @Environment(\.formFieldState) private var state
    @Environment(\.formFieldIsRequired) private var isRequired
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @AccessibilityFocusState private var isContentFocused: Bool

    // MARK: - Properties

    var hasTitle: Bool {
        !self.title.isEmptyView
    }
    var hasDescription: Bool {
        !self.description.isEmptyView
    }
    var hasHelper: Bool {
        !self.helper.isEmptyView
    }
    var hasCounter: Bool {
        !self.counter.isEmptyView
    }

    // MARK: - Initialization

    init(
        title: Title,
        description: Description,
        helper: Helper,
        counter: Counter,
        clearAction: (@MainActor () -> Void)?,
        content: Content
    ) {
        self.title = title
        self.description = description
        self.helper = helper
        self.counter = counter
        self.clearAction = clearAction
        self.content = content
    }

    // MARK: - View

    public var body: some View {
        let isAccessibilityStack = self.dynamicTypeSize.isAccessibilitySize && self.horizontalSizeClass == .compact
        let spacing = self.theme.layout.spacing
        let titleBottomPadding = max(self.theme.layout.titleSpacing - spacing, 0)

        SparkVStack(alignment: .leading, spacing: spacing) {
            // Header
            if self.hasTitle || self.hasDescription || self.clearAction != nil {
                SparkAdaptiveStack(
                    axis: .horizontal,
                    alignment: .bottom,
                    spacing: spacing,
                    accessibilityAlignment: .trailing,
                    showAccessibilityStack: isAccessibilityStack
                ) {
                    if self.hasTitle || self.hasDescription {
                        VStack(alignment: .leading, spacing: spacing) {
                            if self.hasTitle {
                                HStack(alignment: .firstTextBaseline, spacing: spacing / 2) {
                                    self.title
                                        .formFieldTitle()

                                    if self.isRequired {
                                        FormFieldRequired()
                                    }
                                }
                                .titleFrame(isAccessibilityStack: isAccessibilityStack)
                                .padding(.bottom, titleBottomPadding)
                                .accessibilityElement(children: .combine)
                                .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldTitle)
                                .accessibilitySortPriority(6)
                            }

                            if self.hasDescription {
                                self.description
                                    .formFieldDescription()
                                    .titleFrame(isAccessibilityStack: isAccessibilityStack)
                                    .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldDescription)
                                    .accessibilitySortPriority(5)
                            }
                        }
                    }

                    SparkOptionalHStack(onStack: isAccessibilityStack) {
                        Spacer(minLength: 0)

                        if let clearAction = self.clearAction {
                            FormFieldClearButton {
                                self.isContentFocused = true
                                clearAction()
                            }
                            .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldClearButton)
                            .accessibilitySortPriority(4)
                            .layoutPriority(3)
                        }
                    }
                }
            }

            // Content
            self.content
                .accessibilityFocused(self.$isContentFocused)
                .accessibilitySortPriority(3)

            // Footer
            if self.hasHelper || self.hasCounter {
                SparkAdaptiveStack(
                    axis: .horizontal,
                    alignment: .top,
                    spacing: spacing,
                    accessibilityAlignment: .trailing,
                    showAccessibilityStack: isAccessibilityStack
                ) {
                    if self.hasHelper {
                        SparkHStack(alignment: .top, spacing: spacing) {
                            self.state.helperImage?
                                .resizable()
                                .scaledToFit()
                                .formFieldHelperImage()
                                .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldHelperImage)
                                .accessibilityHidden(true)

                            self.helper
                                .formFieldHelper()
                                .titleFrame(isAccessibilityStack: isAccessibilityStack)
                                .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldHelperMessage)
                                .accessibilitySortPriority(2)
                        }
                    }

                    SparkOptionalHStack(onStack: isAccessibilityStack) {
                        Spacer(minLength: 0)

                        if self.hasCounter {
                            self.counter
                                .formFieldCounter()
                                .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formFieldCounter)
                                .accessibilitySortPriority(1)
                        }
                    }
                }
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier(FormFieldAccessibilityIdentifier.formField)
        .sparkVisualIdentification()
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func titleFrame(isAccessibilityStack: Bool) -> some View {
        if isAccessibilityStack {
            self.frame(maxWidth: .infinity, alignment: .leading)
        } else {
            self
        }
    }
}
