//
//  ThemeTokenListView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A list of token cards. A tap on a card shows its details in the inspector.
struct ThemeTokenListView<Item: ThemeTokenItem, Preview: View>: View {

    // MARK: - Properties

    let title: String
    let sections: [ThemeTokenSection<Item>]
    /// Add a search bar to filter by section title or item name.
    var isSearchable: Bool = false
    @ViewBuilder let preview: (Item) -> Preview

    @State private var selectedID: String?
    @State private var isInspectorHidden = false
    @State private var searchText = ""

    // MARK: - View

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: Spacing.large.rawValue) {
                ForEach(self.filteredSections) { section in
                    VStack(alignment: .leading, spacing: Spacing.small.rawValue) {
                        if let title = section.title {
                            Text(title)
                                .font(.headline)
                                .foregroundStyle(.secondary)
                        }

                        ForEach(section.items) { item in
                            self.cardView(item)
                        }
                    }
                }
            }
            .padding(Spacing.medium.rawValue)
        }
        .overlay {
            if self.filteredSections.isEmpty, !self.searchText.isEmpty {
                ContentUnavailableView.search(text: self.searchText)
            }
        }
        .searchable(isEnabled: self.isSearchable, text: self.$searchText)
        .navigationTitle(self.title)
        .inspector(isPresented: self.isInspectorPresented) {
            ThemeTokenDetailView(
                detail: self.selectedItem?.detail,
                emptyText: .themeSelectToken
            ) {
                if let item = self.selectedItem {
                    self.preview(item)
                }
            }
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

    // MARK: - Card View

    private func cardView(_ item: Item) -> some View {
        ThemeTokenCardView(isSelected: self.selectedID == item.id) {
            VStack(alignment: .leading, spacing: Spacing.small.rawValue) {
                Text(item.name)

                self.preview(item)
            }
        } action: {
            self.selectedID = item.id
            self.isInspectorHidden = false
        }
    }

    // MARK: - Getter

    /// A section matching the search is fully displayed, otherwise only its matching items.
    private var filteredSections: [ThemeTokenSection<Item>] {
        let query = self.searchText.trimmingCharacters(in: .whitespaces)
        guard self.isSearchable, !query.isEmpty else {
            return self.sections
        }

        return self.sections.compactMap { section in
            if section.title?.localizedCaseInsensitiveContains(query) == true {
                return section
            }

            let items = section.items.filter { $0.name.localizedCaseInsensitiveContains(query) }
            return items.isEmpty ? nil : ThemeTokenSection(title: section.title, items: items)
        }
    }

    /// Read from the sections so the details are refreshed when the theme changes.
    private var selectedItem: Item? {
        self.sections
            .flatMap(\.items)
            .first { $0.id == self.selectedID }
    }

    private var isInspectorPresented: Binding<Bool> {
        Binding(
            get: {
                OperatingSystem.value(
                    iOS: self.selectedID != nil,
                    macOS: !self.isInspectorHidden
                )
            },
            set: { isPresented in
                switch OperatingSystem.current {
                case .iOS: if !isPresented { self.selectedID = nil }
                case .macOS: self.isInspectorHidden = !isPresented
                }
            }
        )
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func searchable(isEnabled: Bool, text: Binding<String>) -> some View {
        if isEnabled {
            self.searchable(text: text, prompt: String.themeSearchPrompt)
        } else {
            self
        }
    }
}
