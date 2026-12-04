//
//  FileUploadPreviewPDFViewer.swift
//  SparkComponentFileUpload
//
//  Created by robin.lemaire on 03/04/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import PDFKit

struct FileUploadPreviewPDFViewer: View {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    var body: some View {
        PDFKitViewRepresentable(url: self.url)
    }
}

// MARK: - View Representable

#if os(macOS)
private struct PDFKitViewRepresentable: NSViewRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    func makeNSView(context: Context) -> PDFView {
        return .make(url: self.url)
    }

    func updateNSView(_ nsView: PDFView, context: Context) {
    }
}
#else
private struct PDFKitViewRepresentable: UIViewRepresentable {

    // MARK: - Properties

    let url: URL

    // MARK: - View

    func makeUIView(context: Context) -> PDFView {
        return .make(url: self.url)
    }

    func updateUIView(_ uiView: PDFView, context: Context) {
    }
}
#endif

// MARK: - Extension

private extension PDFView {

    // MARK: - Methods

    static func make(url: URL) -> PDFView {
        let pdfView = PDFView()
        pdfView.document = PDFDocument(url: url)
        pdfView.autoScales = true
        return pdfView
    }
}
