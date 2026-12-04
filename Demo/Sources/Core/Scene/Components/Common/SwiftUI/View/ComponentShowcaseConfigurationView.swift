//
//  ComponentShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The global configuration of the playground component of a documentation page.
/// Contains the common items (theme, enabled, accessibility, size, global settings)
/// and the specific items of the component.
struct ComponentShowcaseConfigurationView<
    Model: ComponentShowcaseModel,
    ComponentView: View,
    MainItemsView: View,
    OtherSectionItemsView: View,
    OtherAccessibilityItemsView: View
>: View {

    // MARK: - Properties

    @Environment(\.dismiss) private var dismiss
    @Bindable private var model: Model
    @State private var customDynamicTypeSize = DynamicTypeSize.large
    @Environment(\.dynamicTypeSize) private var realDynamicTypeSize

    private let componentView: () -> ComponentView
    private let mainItemsView: () -> MainItemsView
    private let otherSectionItemsView: () -> OtherSectionItemsView
    private let otherAccessibilityItemsView: (() -> OtherAccessibilityItemsView)?

    // MARK: - Initialization

    init(
        model: Model,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> MainItemsView
    ) where OtherSectionItemsView == EmptyView, OtherAccessibilityItemsView == EmptyView {
        self.init(
            model: model,
            componentView: componentView,
            mainItemsView: mainItemsView,
            otherSectionItemsView: { EmptyView() },
            optionalOtherAccessibilityItemsView: nil
        )
    }

    init(
        model: Model,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> MainItemsView,
        @ViewBuilder otherSectionItemsView: @escaping () -> OtherSectionItemsView
    ) where OtherAccessibilityItemsView == EmptyView {
        self.init(
            model: model,
            componentView: componentView,
            mainItemsView: mainItemsView,
            otherSectionItemsView: otherSectionItemsView,
            optionalOtherAccessibilityItemsView: nil
        )
    }

    init(
        model: Model,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> MainItemsView,
        @ViewBuilder otherAccessibilityItemsView: @escaping () -> OtherAccessibilityItemsView
    ) where OtherSectionItemsView == EmptyView {
        self.init(
            model: model,
            componentView: componentView,
            mainItemsView: mainItemsView,
            otherSectionItemsView: { EmptyView() },
            optionalOtherAccessibilityItemsView: otherAccessibilityItemsView
        )
    }

    init(
        model: Model,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> MainItemsView,
        @ViewBuilder otherSectionItemsView: @escaping () -> OtherSectionItemsView,
        @ViewBuilder otherAccessibilityItemsView: @escaping () -> OtherAccessibilityItemsView
    ) {
        self.init(
            model: model,
            componentView: componentView,
            mainItemsView: mainItemsView,
            otherSectionItemsView: otherSectionItemsView,
            optionalOtherAccessibilityItemsView: otherAccessibilityItemsView
        )
    }

    private init(
        model: Model,
        componentView: @escaping () -> ComponentView,
        mainItemsView: @escaping () -> MainItemsView,
        otherSectionItemsView: @escaping () -> OtherSectionItemsView,
        optionalOtherAccessibilityItemsView: (() -> OtherAccessibilityItemsView)?
    ) {
        self.model = model
        self.componentView = componentView
        self.mainItemsView = mainItemsView
        self.otherSectionItemsView = otherSectionItemsView
        self.otherAccessibilityItemsView = optionalOtherAccessibilityItemsView
    }

    // MARK: - View

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Component
                self.componentView()
                    .dynamicTypeSize(self.customDynamicTypeSize)
                    .frame(maxWidth: .infinity)
                    .padding()

                Divider()

                self.formView()
            }
            .toolbar {
                #if os(macOS)
                ToolbarItem {
                    Button(String.showcaseClose) {
                        self.dismiss()
                    }
                }
                #endif
            }
        }
        .onAppear {
            self.customDynamicTypeSize = self.realDynamicTypeSize
        }
        .onChange(of: self.realDynamicTypeSize) {
            self.customDynamicTypeSize = self.realDynamicTypeSize
        }
    }

    // MARK: - Builder

    @ViewBuilder
    private func formView() -> some View {
        Form {
            // Component properties
            self.propertiesSection()

            self.otherSectionItemsView()

            // Accessibility properties
            self.accessibilitySection()

            // Size properties
            self.sizeSection()

            // Settings properties
            self.globalSettingsSection()
        }
        .formStyle(.grouped)
        .dynamicTypeSize(...DynamicTypeSize.large)
    }

    @ViewBuilder
    private func propertiesSection() -> some View {
        Section("Properties") {
            ThemeConfigurationItemView(
                name: "theme",
                values: DemoThemes.shared.themes,
                selectedValue: self.$model.theme
            )

            self.mainItemsView()

            if self.model.isEnabled.showInShowcase {
                ToggleConfigurationItemView(
                    name: "is enabled",
                    isOn: self.$model.isEnabled.value
                )
            }
        }
    }

    @ViewBuilder
    private func accessibilitySection() -> some View {
        let isAccessibilityLabel = self.model.accessibilityLabel.showInShowcase
        let isAccessibilityValue = self.model.accessibilityValue.showInShowcase
        let isAccessibilityHint = self.model.accessibilityHint.showInShowcase
        let isAccessibilityLargeContentTitle = self.model.accessibilityLargeContentTitle.showInShowcase
        let isOtherAccessibilityItemsView = self.otherAccessibilityItemsView != nil

        if isAccessibilityLabel || isAccessibilityValue || isAccessibilityHint || isAccessibilityLargeContentTitle || isOtherAccessibilityItemsView {
            Section("Accessibility") {
                if isAccessibilityLabel {
                    TextFieldConfigurationItemView(
                        name: "Label",
                        text: self.$model.accessibilityLabel.value
                    )
                }

                if isAccessibilityValue {
                    TextFieldConfigurationItemView(
                        name: "Value",
                        text: self.$model.accessibilityValue.value
                    )
                }

                if isAccessibilityHint {
                    TextFieldConfigurationItemView(
                        name: "Hint",
                        text: self.$model.accessibilityHint.value
                    )
                }

                if isAccessibilityLargeContentTitle {
                    TextFieldConfigurationItemView(
                        name: "Large Content Title",
                        text: self.$model.accessibilityLargeContentTitle.value,
                        orientation: .vertical
                    )
                }

                self.otherAccessibilityItemsView?()
            }
        }
    }

    @ViewBuilder
    private func sizeSection() -> some View {
        self.sizeSection(self.$model.width)
        self.sizeSection(self.$model.height)

        if self.model.isMinWidth.showInShowcase {
            Section("Width") {
                ToggleConfigurationItemView(
                    name: "Takes minimun space",
                    isOn: self.$model.isMinWidth.value
                )
            }
        }
    }

    @ViewBuilder
    private func sizeSection(_ item: Binding<ShowShowcaseSize>) -> some View {
        if item.wrappedValue.showInShowcase {
            Section(item.wrappedValue.name) {
                TextFieldConfigurationItemView(
                    name: item.wrappedValue.name,
                    text: item.text,
                    keyboardType: .numberPad
                )

                TextFieldConfigurationItemView(
                    name: "min",
                    text: item.minText,
                    keyboardType: .numberPad
                )

                HStack {
                    TextFieldConfigurationItemView(
                        name: "max",
                        text: item.maxText,
                        keyboardType: .numberPad
                    )

                    Divider()
                        .frame(height: 16)

                    ToggleConfigurationItemView(
                        name: "is ∞",
                        isOn: item.infinite
                    )
                }

                EnumConfigurationItemView(
                    name: "alignment",
                    values: StackAlignment.allCases,
                    selectedValue: item.alignment
                )
            }
        }
    }

    @ViewBuilder
    private func globalSettingsSection() -> some View {
        Section("Global Settings") {
            DynamicTypeConfigurationItemView(selectedValue: self.$customDynamicTypeSize)
        }
    }
}
