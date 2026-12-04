//
//  ComponentConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/01/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct ComponentConfigurationView<
    Configuration: ComponentConfiguration,
    ComponentView: View,
    ConfigurationItemsView: View,
    OtherConfigurationItemsView: View,
    OtherAccessibilityItemsView: View
>: View {

    // MARK: - Properties

    @Environment(\.dismiss) var dismiss
    @Binding private var configuration: Configuration
    @State private var customDynamicTypeSize = DynamicTypeSize.large
    @Environment(\.dynamicTypeSize) var realDynamicTypeSize
    @State var colorScheme: ColorScheme = .light

    private let componentView: () -> ComponentView
    private var mainItemsView: (() -> ConfigurationItemsView)?
    private var otherSectionItemsView: (() -> OtherConfigurationItemsView)?
    private var otherAccessibilityItemsView: (() -> OtherAccessibilityItemsView)?

    // MARK: - Initialization

    init(
        configuration: Binding<Configuration>,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> ConfigurationItemsView
    ) where OtherConfigurationItemsView == EmptyView, OtherAccessibilityItemsView == EmptyView {
        self._configuration = configuration
        self.componentView = componentView
        self.mainItemsView = mainItemsView
    }

    init(
        configuration: Binding<Configuration>,
        @ViewBuilder componentView: @escaping () -> ComponentView
    ) where ConfigurationItemsView == EmptyView, OtherConfigurationItemsView == EmptyView, OtherAccessibilityItemsView == EmptyView {
        self._configuration = configuration
        self.componentView = componentView
    }

    init(
        configuration: Binding<Configuration>,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> ConfigurationItemsView,
        @ViewBuilder otherSectionItemsView: @escaping () -> OtherConfigurationItemsView
    ) where OtherAccessibilityItemsView == EmptyView {
        self._configuration = configuration
        self.componentView = componentView
        self.mainItemsView = mainItemsView
        self.otherSectionItemsView = otherSectionItemsView
    }

    init(
        configuration: Binding<Configuration>,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> ConfigurationItemsView,
        @ViewBuilder otherAccessibilityItemsView: @escaping () -> OtherAccessibilityItemsView
    ) where OtherConfigurationItemsView == EmptyView {
        self._configuration = configuration
        self.componentView = componentView
        self.mainItemsView = mainItemsView
        self.otherAccessibilityItemsView = otherAccessibilityItemsView
    }

    init(
        configuration: Binding<Configuration>,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder mainItemsView: @escaping () -> ConfigurationItemsView,
        @ViewBuilder otherSectionItemsView: @escaping () -> OtherConfigurationItemsView,
        @ViewBuilder otherAccessibilityItemsView: @escaping () -> OtherAccessibilityItemsView
    ) {
        self._configuration = configuration
        self.componentView = componentView
        self.mainItemsView = mainItemsView
        self.otherSectionItemsView = otherSectionItemsView
        self.otherAccessibilityItemsView = otherAccessibilityItemsView
    }

    // MARK: - View

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: .medium) {
                // Component
                self.componentView()
                    .dynamicTypeSize(self.customDynamicTypeSize)
                    .frame(maxHeight: 300)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, .xLarge)

                List {
                    // *****
                    // Component properties
                    Section("Properties") {
                        ThemeConfigurationItemView(
                            name: "theme",
                            values: DemoThemes.shared.themes,
                            selectedValue: self.$configuration.theme
                        )

                        self.mainItemsView?()

                        if self.configuration.isEnabled.showConfiguration {
                            ToggleConfigurationItemView(
                                name: "is enabled",
                                isOn: self.$configuration.isEnabled.value
                            )
                        }

                        if self.configuration.uiKitIsSelected.showConfiguration {
                            ToggleConfigurationItemView(
                                name: "is selected",
                                isOn: self.$configuration.uiKitIsSelected.value
                            )
                        }

                        if self.configuration.uiKitControlType.showConfiguration {
                            OptionalEnumConfigurationItemView(
                                name: "control type",
                                values: self.configuration.uiKitControlType.cases,
                                selectedValue: self.$configuration.uiKitControlType.value
                            )
                        }
                    }

                    self.otherSectionItemsView?()
                    // *****

                    // Accessibility properties
                    self.createAccessibilitySection()

                    // Size properties
                    self.createSizeSection()

                    // Settings properties (just for sheet)
                    self.createGlobalSettingsSection()

                    Section {
                        Button("Dismiss") {
                            self.dismiss()
                        }
                    }
                }
                .listStyle(.automatic)
                .scrollIndicators(.hidden)
                .dynamicTypeSize(...DynamicTypeSize.large)
            }
            .padding(.top, .large)
            .frame(maxWidth: .infinity)
            .background(Color.demoGroupedBackground)
            .environment(\.colorScheme, self.colorScheme)
        }
        .onAppear() {
            self.customDynamicTypeSize = self.realDynamicTypeSize
        }
        .onChange(of: self.realDynamicTypeSize) {
            self.customDynamicTypeSize = self.realDynamicTypeSize
        }
    }

    // MARK: - Builder

    @ViewBuilder
    private func createAccessibilitySection() -> some View {
        let isAccessibilityLabel = self.configuration.accessibilityLabel.showConfiguration
        let isAccessibilityValue = self.configuration.accessibilityValue.showConfiguration
        let isAccessibilityHint = self.configuration.accessibilityHint.showConfiguration
        let isAccessibilityLargeContentTitle = self.configuration.accessibilityLargeContentTitle.showConfiguration
        let isOtherAccessibilityItemsView = self.otherAccessibilityItemsView != nil

        if isAccessibilityLabel || isAccessibilityValue || isAccessibilityHint || isAccessibilityLargeContentTitle || isOtherAccessibilityItemsView {
            Section("Accessibility") {
                if isAccessibilityLabel {
                    TextFieldConfigurationItemView(
                        name: "Label",
                        text: self.$configuration.accessibilityLabel.value
                    )
                }

                if isAccessibilityValue {
                    TextFieldConfigurationItemView(
                        name: "Value",
                        text: self.$configuration.accessibilityValue.value
                    )
                }

                if isAccessibilityHint {
                    TextFieldConfigurationItemView(
                        name: "Hint",
                        text: self.$configuration.accessibilityHint.value
                    )
                }

                if isAccessibilityLargeContentTitle {
                    TextFieldConfigurationItemView(
                        name: "Large Content Title",
                        text: self.$configuration.accessibilityLargeContentTitle.value,
                        orientation: .vertical
                    )
                }

                self.otherAccessibilityItemsView?()
            }
        }
    }

    @ViewBuilder
    private func createSizeSection() -> some View {
        let configurations = [
            self.$configuration.height
        ]

        if configurations.contains(where: { $0.showConfiguration.wrappedValue }) {
            ForEach(configurations, id: \.id) { $item in
                if item.showConfiguration {
                    Section(item.name) {
                        TextFieldConfigurationItemView(
                            name: item.name,
                            text: $item.text,
                            keyboardType: .numberPad
                        )

                        TextFieldConfigurationItemView(
                            name: "min",
                            text: $item.minText,
                            keyboardType: .numberPad
                        )

                        TextFieldConfigurationItemView(
                            name: "max",
                            text: $item.maxText,
                            keyboardType: .numberPad
                        )

                        EnumConfigurationItemView(
                            name: "alignment",
                            values: StackAlignment.allCases,
                            selectedValue: $item.alignment
                        )
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func createGlobalSettingsSection() -> some View {
        Section("Global Settings") {
            DynamicTypeConfigurationItemView(selectedValue: self.$customDynamicTypeSize)
            ColorSchemeConfigurationItemView(selectedValue: self.$colorScheme)
        }
    }
}
#endif
