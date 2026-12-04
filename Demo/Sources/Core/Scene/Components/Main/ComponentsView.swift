//
//  ComponentsView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 15/01/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import SwiftUI

struct ComponentsView: View {

    // MARK: - Properties

    let framework: Framework
    @State private var familly: Familly = .all
    @State private var searchText = ""
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @AppStorage("latest_component", store: .init(suiteName: "spark.ios.latest_component")) var latestComponent: Component?

    var searchResults: [Component] {
        let allCases = Component.allCases(
            for: self.framework,
            familly: self.familly
        )

        let filteredResults = if self.searchText.isEmpty {
            allCases
        } else {
            allCases.filter {
                $0.name.localizedLowercase.contains(self.searchText.localizedLowercase) ||
                $0.familly.name.localizedLowercase.contains(self.searchText.localizedLowercase)
            }
        }

        return filteredResults.sorted(by: { $0.rawValue < $1.rawValue })
    }

    // MARK: - View

    var body: some View {
#if os(macOS)
        NavigationSplitView {
            self.sidebar
        } detail: {
            NavigationStack {
                self.componentsList
            }
        }
#else
        NavigationStack {
            self.componentsList
                .toolbar {
                    Menu(String.settings, systemImage: "slider.horizontal.3") {
                        Picker(String.componentsSelectFamilly, selection: self.$familly) {
                            ForEach(Familly.allCases, id: \.rawValue) { familly in
                                Text(familly.name)
                                    .tag(familly)
                            }
                        }
                    }
                }
        }
#endif
    }

    // MARK: - Sidebar View

#if os(macOS)
    private var sidebar: some View {
        List(selection: Binding<Familly?>(
            get: { self.familly },
            set: { self.familly = $0 ?? .all }
        )) {
            Section(String.componentsFamilies) {
                ForEach(Familly.allCases, id: \.self) { familly in
                    Label(familly.name, systemImage: familly.icon)
                        .tag(familly)
                }
            }
        }
        .listStyle(.sidebar)
        .navigationSplitViewColumnWidth(min: 180, ideal: 220)
    }
#endif

    // MARK: - Components List View

    private var isCompact: Bool {
#if os(iOS)
        self.horizontalSizeClass == .compact
#else
        false
#endif
    }

    private var componentsList: some View {
        self.navigation(self.grid)
    }

    // MARK: - Grid View

    private var gridColumns: [GridItem] {
        let minimum: CGFloat = self.isCompact ? 150 : 220
        let maximum: CGFloat = self.isCompact ? 250 : 320
        return [GridItem(.adaptive(minimum: minimum, maximum: maximum), spacing: 16, alignment: .top)]
    }

    private var grid: some View {
        ScrollView {
            LazyVGrid(
                columns: self.gridColumns,
                alignment: .leading,
                spacing: 16
            ) {
                if OperatingSystem.current.isIOS, let latestComponent, self.familly == .all {
                    Section {
                        self.gridCell(component: latestComponent)
                    } header: {
                        self.gridHeader(.componentsLatest)
                    }
                }

                Section {
                    ForEach(self.searchResults, id: \.self) { component in
                        self.gridCell(component: component)
                    }
                } header: {
                    self.gridHeader(.componentsAll)
                } footer: {
                    Text(String.componentsCount(self.searchResults.count))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding()
        }
        .background(Color.demoGroupedBackground)
    }

    private func gridHeader(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 8)
    }

    // MARK: - Cell View

    private func gridCell(component: Component) -> some View {
        NavigationLink(value: component) {
            VStack(alignment: .leading, spacing: .small) {
                component.illustrationView
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))

                VStack(alignment: .leading, spacing: Spacing.none) {
                    Text(component.name)
                        .font(.headline)
                        .foregroundStyle(Color.level1)
                        .lineLimit(1)

                    Text(component.familly.name)
                        .font(.footnote)
                        .italic()
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.all, .small)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                    .fill(Color.demoSecondaryGroupedBackground)
            }
            .contentShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Navigation

    private func navigation(_ content: some View) -> some View {
        content
            .navigationDestination(for: Component.self, destination: { component in
                switch self.framework {
                case .uiKit:
                    component.uiKitComponent
                        .background(Color.demoGroupedBackground)
                        .navigationTitle(component.name)
                        .onAppear() {
                            self.latestComponent = component
                        }

                case .swiftUI:
                    component.swiftUIComponent
                        .navigationTitle(component.name)
                        .onAppear() {
                            self.latestComponent = component
                        }
                }
            })
            .navigationTitle(self.framework.name)
            .demoInlineNavigationTitle()
            .searchable(text: self.$searchText)
    }
}

#Preview {
    ComponentsView(framework: .swiftUI)
}
