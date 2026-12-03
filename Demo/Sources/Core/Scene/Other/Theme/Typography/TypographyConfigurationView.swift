//
//  TypographyConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkTheming

/// The details of the selected typography, split in tabs (info, custom configuration and code syntax).
/// Displayed in the inspector (right column on macOS, bottom sheet on iOS).
struct TypographyConfigurationView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    let selection: TypographySelection?
    @Binding var customConfiguration: TypographyCustomConfiguration

    @State private var tab: Tab = .info
    @State private var showCopiedToast = false

    // MARK: - View

    var body: some View {
        VStack(spacing: .zero) {
            DemoTabPicker(selection: self.$tab, tabs: self.tabs, icon: \.icon, name: \.name)
                .padding(.horizontal, Spacing.medium.rawValue)
                .padding(.top, Spacing.medium.rawValue)

            Form {
                switch self.selection {
                case let .item(item):
                    switch self.tab {
                    case .info, .custom:
                        self.infoSection(
                            name: item.name,
                            size: item.size,
                            weight: item.weight,
                            style: item.style,
                            font: item.font
                        )
                    case .codeSyntax: self.codeSection(Self.codeSyntaxes(for: item))
                    }
                case .custom:
                    switch self.tab {
                    case .info:
                        self.infoSection(
                            name: .typographyCustom,
                            size: "\(Int(self.customConfiguration.size))",
                            weight: "\(self.customConfiguration.weight)",
                            style: "\(self.customConfiguration.style)",
                            font: self.customFont
                        )
                    case .custom:
                        self.customSection()
                    case .codeSyntax: self.codeSection(Self.customCodeSyntaxes(for: self.customConfiguration))
                    }
                case nil:
                    Text(String.typographySelect)
                        .foregroundStyle(.secondary)
                }
            }
            .formStyle(.grouped)
        }
        .toast(String.copied, isPresented: self.$showCopiedToast)
        .onChange(of: self.selection) {
            // The custom tab only exists for the custom cell.
            if !self.tabs.contains(self.tab) {
                self.tab = .info
            }
        }
    }

    // MARK: - Info Section

    private func infoSection(
        name: String,
        size: String,
        weight: String,
        style: String,
        font: Font
    ) -> some View {
        Section {
            LabeledContent {
                Text(size)
            } label: {
                Label(String.size, systemImage: "textformat.size")
            }

            LabeledContent {
                Text(weight.capitalized)
            } label: {
                Label(String.weight, systemImage: "bold")
            }

            LabeledContent {
                Text(style)
            } label: {
                Label(String.style, systemImage: "textformat")
            }
        } header: {
            Text(name)
                .font(.headline)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        } footer: {
            self.paragraphView(font: font)
        }
    }

    private func paragraphView(font: Font) -> some View {
        Text(Self.paragraph)
            .font(font)
            .textCase(nil)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Custom Section

    private func customSection() -> some View {
        Section {
            TypographyCustomConfigurationView(configuration: self.$customConfiguration)
        } header: {
            Text("custom")
                .font(.headline)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        } footer: {
            self.paragraphView(font: self.customFont)
        }
    }

    // MARK: - Constants

    private static let paragraph: String = .typographyParagraph

    // MARK: - Code Section

    private func codeSection(_ contents: [CodeSyntax]) -> some View {
        ForEach(contents, id: \.self) { content in
            Section {
                ScrollView(.horizontal) {
                    Text(CodeSyntaxStyle.apply(content.code))
                        .textSelection(.enabled)
                }
                .scrollIndicators(.hidden)
            } header: {
                HStack {
                    Text(content.title)

                    Spacer()

                    Button(String.copy, systemImage: "doc.on.doc") {
                        DemoPasteboard.copy(content.code)
                        self.showCopiedToast = true
                    }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.borderless)
                }
            }
        }
    }

    // MARK: - Getter

    private var tabs: [Tab] {
        return if self.selection == .custom {
            Tab.allCases
        } else {
            Tab.allCases.filter { $0 != .custom }
        }
    }

    private var customFont: Font {
        self.theme.value.typography.custom(
            size: self.customConfiguration.size,
            weight: self.customConfiguration.weight,
            style: self.customConfiguration.style
        ).font
    }

    private static func codeSyntaxes(for item: TypographyItemViewModel) -> [CodeSyntax] {
        return [
            .init(title: "SwiftUI", code: "Text(\"Hello\")\n    .font(theme.typography.\(item.name).font)"),
            .init(title: "UIKit", code: "label.font = theme.typography.\(item.name).uiFont")
        ]
    }

    private static func customCodeSyntaxes(for configuration: TypographyCustomConfiguration) -> [CodeSyntax] {
        let token = "theme.typography.custom(size: \(Int(configuration.size)), weight: .\(configuration.weight), style: .\(configuration.style))"

        return [
            .init(title: "SwiftUI", code: "Text(\"Text\")\n    .font(\(token).font)"),
            .init(title: "UIKit", code: "label.font = \(token).uiFont")
        ]
    }
}

// MARK: - Selection

/// The selected cell of the typography list.
enum TypographySelection: Hashable {
    case item(TypographyItemViewModel)
    case custom
}

// MARK: - Tab

extension TypographyConfigurationView {

    enum Tab: String, CaseIterable, Hashable {
        case info
        case custom
        case codeSyntax

        // MARK: - Properties

        var icon: String {
            return switch self {
            case .info: "info.circle"
            case .custom: "slider.horizontal.3"
            case .codeSyntax: "curlybraces"
            }
        }

        var name: String {
            return switch self {
            case .info: .tabInfo
            case .custom: .typographyCustom
            case .codeSyntax: .tabCodeSyntax
            }
        }
    }
}
