//
//  IconographyView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/09/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

struct IconographyView: View {

    // MARK: - Properties

    private let items = IconographyItem.all
    private let columns = [GridItem(.adaptive(minimum: 110), alignment: .top)]

    @State private var selectedItem: IconographyItem?
    @State private var isInspectorHidden = false

    @State private var searchText = ""
    @State private var filter: IconographyFilter = .all
    @State private var color: Color = .primary
    @State private var backgroundColor: Color = .secondary.opacity(0.12)
    @State private var size: IconographySize = .medium

    private var filteredItems: [IconographyItem] {
        let filtered = self.items.filter {
            self.filter == .all || $0.category == self.filter
        }

        let searched = if self.searchText.isEmpty {
            filtered
        } else {
            filtered.filter {
                $0.name.localizedLowercase.contains(self.searchText.localizedLowercase)
            }
        }

        return searched.sorted { $0.name < $1.name }
    }

    // MARK: - View

    var body: some View {
        Group {
            #if os(macOS)
            NavigationSplitView {
                self.sidebar
            } detail: {
                NavigationStack {
                    self.grid
                }
            }
            #else
            NavigationStack {
                self.grid
            }
            #endif
        }
    }

    // MARK: - Sidebar View

    #if os(macOS)
    private var sidebar: some View {
        List(selection: Binding<IconographyFilter?>(
            get: { self.filter },
            set: { self.filter = $0 ?? .all }
        )) {
            Section(String.iconographyFilters) {
                ForEach(IconographyFilter.allCases, id: \.self) { filter in
                    Label(filter.name, systemImage: filter.icon)
                        .tag(filter)
                }
            }
        }
        .listStyle(.sidebar)
        .navigationSplitViewColumnWidth(min: 180, ideal: 220)
    }
    #endif

    // MARK: - Grid View

    private var grid: some View {
        ScrollView {
            LazyVGrid(columns: self.columns, spacing: Spacing.medium.rawValue) {
                ForEach(self.filteredItems) { item in
                    self.itemView(item)
                }
            }
            .padding(Spacing.medium.rawValue)
        }
        .overlay {
            if self.filteredItems.isEmpty {
                Text(String.iconographyNoIconFound)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle(String.iconographyTitle)
        .demoInlineNavigationTitle()
        .searchable(text: self.$searchText)
        .inspector(isPresented: self.isInspectorPresented) {
            IconographyConfigurationView(
                item: self.selectedItem,
                size: self.$size,
                color: self.$color,
                backgroundColor: self.$backgroundColor
            )
            .inspectorColumnWidth(min: 260, ideal: 300)
            .presentationDetents([.medium, .large])
        }
        .toolbar {
            #if os(macOS)
            ToolbarItem(placement: .demoTrailing) {
                Button(
                    self.isInspectorHidden ? String.showConfiguration : String.hideConfiguration,
                    systemImage: "sidebar.right"
                ) {
                    self.isInspectorHidden.toggle()
                }
            }
            #endif

            #if os(iOS)
            ToolbarItem(placement: .demoTrailing) {
                Menu(String.settings, systemImage: "slider.horizontal.3") {
                    Picker(String.iconographyFilter, selection: self.$filter) {
                        ForEach(IconographyFilter.allCases, id: \.rawValue) { filter in
                            Text(filter.name)
                                .tag(filter)
                        }
                    }
                }
            }
            #endif
        }
    }

    // MARK: - Item View

    private func itemView(_ item: IconographyItem) -> some View {
        let isSelected = self.selectedItem?.id == item.id

        return VStack(spacing: Spacing.small.rawValue) {
            item.image
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(size: self.size.rawValue)
                .foregroundStyle(self.color)
                .frame(height: 70)
                .frame(maxWidth: .infinity)
                .background {
                    RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                        .fill(self.backgroundColor)
                }
                .overlay {
                    RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                        .strokeBorder(
                            isSelected ? Color.accentColor : Color.secondary.opacity(0.25),
                            lineWidth: isSelected ? 2 : 1
                        )
                }

            Text(item.name)
                .font(.callout)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .top)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            self.selectedItem = item
            self.isInspectorHidden = false
        }
    }

    // MARK: - Getter

    private var isInspectorPresented: Binding<Bool> {
        Binding(
            get: {
                OperatingSystem.value(
                    iOS: self.selectedItem != nil,
                    macOS: !self.isInspectorHidden
                )
            },
            set: { isPresented in
                switch OperatingSystem.current {
                case .iOS: if !isPresented { self.selectedItem = nil }
                case .macOS: self.isInspectorHidden = !isPresented
                }
            }
        )
    }
}
