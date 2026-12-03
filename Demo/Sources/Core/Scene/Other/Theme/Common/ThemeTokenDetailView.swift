//
//  ThemeTokenDetailView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The details of the selected token, split in tabs (info and code syntax).
/// Displayed in the inspector (right column on macOS, bottom sheet on iOS).
struct ThemeTokenDetailView<Preview: View>: View {

    // MARK: - Properties

    let detail: ThemeTokenDetail?
    let emptyText: String
    @ViewBuilder let preview: () -> Preview

    @State private var tab: Tab = .info
    @State private var showCopiedToast = false

    // MARK: - View

    var body: some View {
        VStack(spacing: .zero) {
            DemoTabPicker(selection: self.$tab, icon: \.icon, name: \.name)
                .padding(.horizontal, Spacing.medium.rawValue)
                .padding(.top, Spacing.medium.rawValue)

            Form {
                if let detail = self.detail {
                    switch self.tab {
                    case .info: self.infoSection(detail)
                    case .codeSyntax: self.codeSection(detail.codeSyntaxes)
                    }
                } else {
                    Text(self.emptyText)
                        .foregroundStyle(.secondary)
                }
            }
            .formStyle(.grouped)
        }
        .toast(String.copied, isPresented: self.$showCopiedToast)
    }

    // MARK: - Info Section

    private func infoSection(_ detail: ThemeTokenDetail) -> some View {
        Section {
            ForEach(detail.infos, id: \.self) { info in
                LabeledContent {
                    Text(info.value)
                        .textSelection(.enabled)
                } label: {
                    Label(info.label, systemImage: info.icon)
                }
            }
        } header: {
            Text(detail.title)
                .font(.headline)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        } footer: {
            self.preview()
                .environment(\.isThemeTokenDetail, true)
                .padding(.vertical, Spacing.medium.rawValue)
        }
    }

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
}

// MARK: - Tab

extension ThemeTokenDetailView {

    enum Tab: String, CaseIterable, Hashable {
        case info
        case codeSyntax

        // MARK: - Properties

        var icon: String {
            return switch self {
            case .info: "info.circle"
            case .codeSyntax: "curlybraces"
            }
        }

        var name: String {
            return switch self {
            case .info: .tabInfo
            case .codeSyntax: .tabCodeSyntax
            }
        }
    }
}

// MARK: - Environment

extension EnvironmentValues {
    /// True when the preview is displayed in the details (inspector), false in the card.
    @Entry var isThemeTokenDetail = false
}
