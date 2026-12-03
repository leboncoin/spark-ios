//
//  ShowcaseWebView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

#if os(iOS)
import SafariServices
#else
import WebKit
#endif

/// A web view displaying an url, presented in a sheet.
/// Safari view controller on iOS, web view with a close button on macOS.
struct ShowcaseWebView: View {

    // MARK: - Properties

    let url: URL

    #if os(macOS)
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    #endif

    // MARK: - View

    var body: some View {
        #if os(iOS)
        SafariView(url: self.url)
            .ignoresSafeArea()
        #else
        NavigationStack {
            VStack(spacing: 0) {
                HStack(spacing: 8) {
                    Text(self.url.absoluteString)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                        .textSelection(.enabled)
                        .help(self.url.absoluteString)

                    Button {
                        self.openURL(self.url)
                    } label: {
                        Image(systemName: "arrow.right.circle.fill")
                    }
                    .buttonStyle(.borderless)

                    Spacer()
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(.bar)

                Divider()

                WebView(url: self.url)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(String.showcaseClose) {
                        self.dismiss()
                    }
                }
            }
        }
        .frame(minWidth: 900, minHeight: 650)
        #endif
    }
}

#if os(iOS)

// MARK: - iOS

private struct SafariView: UIViewControllerRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - Methods

    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: self.url)
    }

    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {
    }
}

#else

// MARK: - macOS

private struct WebView: NSViewRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - Methods

    func makeNSView(context: Context) -> WKWebView {
        let view = WKWebView()
        view.load(URLRequest(url: self.url))
        return view
    }

    func updateNSView(_ view: WKWebView, context: Context) {
    }
}

#endif
