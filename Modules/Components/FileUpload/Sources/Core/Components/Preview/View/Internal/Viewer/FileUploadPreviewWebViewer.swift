//
//  FileUploadPreviewWebViewer.swift
//  SparkComponentFileUpload
//
//  Created by robin.lemaire on 31/03/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import WebKit

struct FileUploadPreviewWebViewer: View {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    var body: some View {
        if #available(iOS 26.0, macOS 26.0, *) {
            WebView(url: self.url)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            WebViewRepresentable(url: self.url)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

// MARK: - View Representable

#if os(macOS)
private struct WebViewRepresentable: NSViewRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    func makeNSView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        webView.load(url: self.url)
    }
}
#else
private struct WebViewRepresentable: UIViewRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        webView.load(url: self.url)
    }
}
#endif

// MARK: - Extension

private extension WKWebView {

    // MARK: - Methods

    func load(url: URL) {
        let request = URLRequest(url: url)
        self.load(request)
    }
}
