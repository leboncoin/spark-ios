//
//  ThemesView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(macOS)
import SwiftUI

/// The themes of the demo app (macOS only), displayed with a left sidebar.
/// Each theme is an expandable entry containing its styles (border, colors, ...).
struct ThemesView: View {

    // MARK: - Selection

    private struct Selection: Hashable {
        let theme: DemoThemes.Theme
        let style: ThemeView.Styles
    }

    // MARK: - Properties

    private var themes: [DemoThemes.Theme] {
        DemoThemes.shared.themes
    }

    @State private var selection: Selection?
    @State private var expandedThemes: Set<DemoThemes.Theme> = Set(DemoThemes.shared.themes)

    // MARK: - View

    var body: some View {
        NavigationSplitView {
            List(selection: self.$selection) {
                ForEach(self.themes, id: \.self) { theme in
                    DisclosureGroup(isExpanded: self.isExpanded(theme)) {
                        ForEach(ThemeView.Styles.allCases, id: \.self) { style in
                            Text(style.name)
                                .tag(Selection(theme: theme, style: style))
                        }
                    } label: {
                        Label(theme.name, systemImage: "paintpalette")
                    }
                }
            }
            .listStyle(.sidebar)
            .navigationSplitViewColumnWidth(min: 180, ideal: 220)
        } detail: {
            NavigationStack {
                if let selection {
                    self.detailView(selection.style)
                        .sparkTheme(selection.theme.value)
                        .navigationTitle(selection.theme.name + " – " + selection.style.name)
                } else {
                    Text(String.themeSelectStyle)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .onAppear {
            if self.selection == nil, let theme = self.themes.first {
                self.selection = .init(theme: theme, style: .border)
            }
        }
    }

    @ViewBuilder
    private func detailView(_ style: ThemeView.Styles) -> some View {
        switch style {
        case .border: BorderView()
        case .colors: ColorView()
        case .dims: DimsView()
        case .elevation: ElevationView()
        case .layout: LayoutView()
        case .typography: TypographyView()
        }
    }

    // MARK: - Getter

    private func isExpanded(_ theme: DemoThemes.Theme) -> Binding<Bool> {
        Binding(
            get: { self.expandedThemes.contains(theme) },
            set: { isExpanded in
                if isExpanded {
                    self.expandedThemes.insert(theme)
                } else {
                    self.expandedThemes.remove(theme)
                }
            }
        )
    }
}
#endif
