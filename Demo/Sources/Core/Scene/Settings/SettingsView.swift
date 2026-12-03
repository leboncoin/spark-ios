//
//  SettingsView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(macOS)
import SwiftUI

/// The settings of the demo app, displayed in the macOS **Settings** window (⌘,),
/// with a left sidebar like the system settings.
///
/// Implementation example :
/// ```swift
/// @main
/// struct MyApp: App {
///
///     var body: some Scene {
///         WindowGroup {
///             MainView()
///         }
///
///         Settings {
///             SettingsView()
///         }
///     }
/// }
/// ```
public struct SettingsView: View {

    // MARK: - Properties

    @State private var section: Section? = .featureToggles

    // MARK: - Initialization

    public init() {
    }

    // MARK: - View

    public var body: some View {
        NavigationSplitView {
            List(Section.allCases, id: \.self, selection: self.$section) { section in
                Label(section.name, systemImage: section.icon)
                    .tag(section)
            }
            .listStyle(.sidebar)
            .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 240)
            .toolbar(removing: .sidebarToggle)
        } detail: {
            if let section {
                section.view
                    .formStyle(.grouped)
                    .navigationTitle(section.name)
            }
        }
        .frame(minWidth: 700, minHeight: 450)
    }
}

// MARK: - Section

extension SettingsView {

    enum Section: String, CaseIterable, Hashable {
        case featureToggles

        // MARK: - Properties

        var name: String {
            return switch self {
            case .featureToggles: .featureToggles
            }
        }

        var icon: String {
            return switch self {
            case .featureToggles: "switch.2"
            }
        }

        // MARK: - View

        @ViewBuilder
        var view: some View {
            switch self {
            case .featureToggles: FeatureTogglesView()
            }
        }
    }
}
#endif
