//
//  ComponentShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The documentation page of a component:
/// - the name of the component and a playground,
/// - the optional interaction section (action or selection),
/// - one section for each property (title, description, configuration, component and code),
/// - the appearances (light / dark / high contrast) section,
/// - the accessibility sizes section.
///
/// The navigation bar contains the Figma and Documentation links (opened in a web view)
/// and the configuration of the playground component (opened in a bottom sheet).
struct ComponentShowcaseView<
    ComponentView: View,
    ConfigurationView: View,
    PropertiesView: View,
    AccessibilitySizesComponentView: View
>: View {

    // MARK: - Properties

    let name: String
    let documentationLinks: any ComponentLinks
    let interaction: ComponentShowcaseInteraction?

    @State private var showConfiguration = false
    @State private var webLink: ShowcaseWebLink?
    @State private var codes = [ComponentShowcaseCode]()
    @State private var selectedCodeID: String?
    @State private var isCodeSidebarHidden = false

    private let componentView: () -> ComponentView
    private let configurationView: () -> ConfigurationView
    private let propertiesView: () -> PropertiesView
    private let accessibilitySizesComponentView: () -> AccessibilitySizesComponentView

    // MARK: - Initialization

    /// - Parameters:
    ///   - accessibilitySizesComponentView: The component displayed in the accessibility sizes section.
    init(
        name: String,
        documentationLinks: any ComponentLinks,
        interaction: ComponentShowcaseInteraction? = nil,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder configurationView: @escaping () -> ConfigurationView,
        @ViewBuilder propertiesView: @escaping () -> PropertiesView,
        @ViewBuilder accessibilitySizesComponentView: @escaping () -> AccessibilitySizesComponentView
    ) {
        self.name = name
        self.documentationLinks = documentationLinks
        self.interaction = interaction
        self.componentView = componentView
        self.configurationView = configurationView
        self.propertiesView = propertiesView
        self.accessibilitySizesComponentView = accessibilitySizesComponentView
    }

    // MARK: - View

    var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading, spacing: .xLarge) {
                // Header
                VStack(alignment: .leading, spacing: .medium) {
                    Text(self.name)
                        .font(.largeTitle)
                        .bold()

                    ComponentShowcasePreviewView {
                        self.componentView()
                            .showcaseComponentMaxWidth()
                    }
                }

                // Interaction
                if let interaction {
                    ComponentShowcaseInteractionView(interaction: interaction) {
                        self.componentView()
                            .showcaseComponentMaxWidth()
                    }
                }

                // Properties
                self.propertiesView()

                // Appearances
                ComponentShowcaseSectionView(
                    title: .showcaseAppearances,
                    description: .showcaseAppearancesDescription
                ) {
                    ComponentShowcaseAppearanceView {
                        self.componentView()
                            .showcaseComponentMaxWidth()
                    }
                }

                // Accessibility sizes (Dynamic Type is not supported on macOS)
                #if !os(macOS)
                ComponentShowcaseSectionView(
                    title: .showcaseAccessibilitySizes,
                    description: .showcaseDynamicTypeDescription
                ) {
                    ComponentShowcaseDynamicTypeView {
                        self.accessibilitySizesComponentView()
                            .showcaseComponentMaxWidth()
                    }
                }
                #endif
            }
            .padding(.all, .medium)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .environment(\.showcaseSelectedCodeID, Binding(
            get: { self.selectedCodeID },
            set: {
                self.selectedCodeID = $0
                self.isCodeSidebarHidden = false
            }
        ))
        .onPreferenceChange(ComponentShowcaseCodePreferenceKey.self) { codes in
            self.codes = codes
        }
        .inspector(isPresented: self.isCodeSidebarPresented) {
            ComponentShowcaseCodeSidebarView(
                code: self.codes.first(where: { $0.id == self.selectedCodeID })
            )
            .inspectorColumnWidth(min: 300, ideal: 380, max: 500)
            .presentationDetents([.medium, .large])
        }
        .toolbar {
            ToolbarItemGroup(placement: .demoTrailing) {
                #if os(macOS)
                Button(
                    self.isCodeSidebarHidden ? String.showcaseShowCode : String.showcaseHideCode,
                    systemImage: "sidebar.right"
                ) {
                    self.isCodeSidebarHidden.toggle()
                }
                #endif

                if let link = ShowcaseWebLink(type: .figma, link: self.documentationLinks.figmaLink) {
                    Button(String.showcaseFigma, systemImage: "f.square") {
                        self.webLink = link
                    }
                }

                if let link = ShowcaseWebLink(type: .documentation, link: self.documentationLinks.documentationLink) {
                    Button(String.showcaseShowcase, systemImage: "book") {
                        self.webLink = link
                    }
                }

                Button(String.showcaseConfiguration, systemImage: "slider.horizontal.3") {
                    self.showConfiguration = true
                }
            }
        }
        .sheet(item: self.$webLink) { webLink in
            ShowcaseWebView(url: webLink.url)
        }
        .sheet(isPresented: self.$showConfiguration) {
            self.configurationView()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: - Initialization

extension ComponentShowcaseView where AccessibilitySizesComponentView == ComponentView {

    /// The accessibility sizes section displays the playground component.
    init(
        name: String,
        documentationLinks: any ComponentLinks,
        interaction: ComponentShowcaseInteraction? = nil,
        @ViewBuilder componentView: @escaping () -> ComponentView,
        @ViewBuilder configurationView: @escaping () -> ConfigurationView,
        @ViewBuilder propertiesView: @escaping () -> PropertiesView
    ) {
        self.init(
            name: name,
            documentationLinks: documentationLinks,
            interaction: interaction,
            componentView: componentView,
            configurationView: configurationView,
            propertiesView: propertiesView,
            accessibilitySizesComponentView: componentView
        )
    }
}

// MARK: - Getter

private extension ComponentShowcaseView {

    /// The code panel is displayed when a property is selected (iOS)
    /// or when the panel is not hidden (macOS).
    var isCodeSidebarPresented: Binding<Bool> {
        Binding(
            get: {
                OperatingSystem.value(
                    iOS: self.selectedCodeID != nil,
                    macOS: !self.isCodeSidebarHidden
                )
            },
            set: { isPresented in
                switch OperatingSystem.current {
                case .iOS: if !isPresented { self.selectedCodeID = nil }
                case .macOS: self.isCodeSidebarHidden = !isPresented
                }
            }
        )
    }
}

// MARK: - Web Link

private struct ShowcaseWebLink: Identifiable {

    // MARK: - Type

    enum LinkType: String {
        case figma
        case documentation
    }

    // MARK: - Properties

    let type: LinkType
    let url: URL

    var id: String {
        self.type.rawValue
    }

    // MARK: - Initialization

    init?(type: LinkType, link: String?) {
        guard let link, let url = URL(string: link) else {
            return nil
        }

        self.type = type
        self.url = url
    }
}
