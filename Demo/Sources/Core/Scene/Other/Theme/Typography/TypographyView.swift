//
//  TypographyView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 08/02/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct TypographyView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    @ObservedObject private var viewModel = TypographyViewModel()

    @State private var selection: TypographySelection?
    @State private var customConfiguration = TypographyCustomConfiguration()
    @State private var isInspectorHidden = false

    // MARK: - View

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: Spacing.large.rawValue) {
                ForEach(self.viewModel.itemViewModels, id: \.self) { itemViewModels in
                    VStack(spacing: Spacing.small.rawValue) {
                        ForEach(itemViewModels, id: \.self) { itemViewModel in
                            self.itemView(itemViewModel)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: Spacing.small.rawValue) {
                    Text(String.typographyCustom)
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    self.selectableView(isSelected: self.selection == .custom) {
                        TypographyCustomView(configuration: self.customConfiguration)
                    } action: {
                        self.selection = .custom
                    }
                }
            }
            .padding(Spacing.medium.rawValue)
        }
        .onChange(of: self.theme, initial: true) {
            self.viewModel.theme = self.theme.value
        }
        .onChange(of: self.viewModel.itemViewModels) {
            // Refresh the selected item with the new theme values.
            if case let .item(item) = self.selection,
               let newItem = self.viewModel.itemViewModels.joined().first(where: { $0.name == item.name }) {
                self.selection = .item(newItem)
            }
        }
        .navigationTitle(String.themeTypography)
        .inspector(isPresented: self.isInspectorPresented) {
            TypographyConfigurationView(
                selection: self.selection,
                customConfiguration: self.$customConfiguration
            )
                .inspectorColumnWidth(min: 260, ideal: 300)
                .presentationDetents([.medium, .large])
        }
        .toolbar {
            #if os(macOS)
            ToolbarItem(placement: .demoTrailing) {
                Button(
                    self.isInspectorHidden ? String.showDetails : String.hideDetails,
                    systemImage: "sidebar.right"
                ) {
                    self.isInspectorHidden.toggle()
                }
            }
            #endif
        }
    }

    // MARK: - Item View

    private func itemView(_ item: TypographyItemViewModel) -> some View {
        let isSelected = if case let .item(selected) = self.selection {
            selected.name == item.name
        } else {
            false
        }

        return self.selectableView(isSelected: isSelected) {
            TypographyItemView(viewModel: item)
        } action: {
            self.selection = .item(item)
        }
    }

    private func selectableView(
        isSelected: Bool,
        @ViewBuilder content: () -> some View,
        action: @escaping () -> Void
    ) -> some View {
        content()
            .padding(Spacing.medium.rawValue)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .fill(Color.secondary.opacity(0.12))
            }
            .overlay {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .strokeBorder(
                        isSelected ? Color.accentColor : Color.secondary.opacity(0.25),
                        lineWidth: isSelected ? 2 : 1
                    )
            }
            .contentShape(Rectangle())
            .onTapGesture {
                action()
                self.isInspectorHidden = false
            }
            .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }

    // MARK: - Getter

    private var isInspectorPresented: Binding<Bool> {
        Binding(
            get: {
                OperatingSystem.value(
                    iOS: self.selection != nil,
                    macOS: !self.isInspectorHidden
                )
            },
            set: { isPresented in
                switch OperatingSystem.current {
                case .iOS: if !isPresented { self.selection = nil }
                case .macOS: self.isInspectorHidden = !isPresented
                }
            }
        )
    }
}
