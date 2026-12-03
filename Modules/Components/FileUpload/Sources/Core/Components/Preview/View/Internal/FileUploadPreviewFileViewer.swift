//
//  FileUploadPreviewFileViewer.swift
//  SparkComponentFileUpload
//
//  Created by robin.lemaire on 30/03/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import WebKit
import SparkResources
@_spi(SI_SPI) import SparkCommon

/// A view that displays files based on their type: images, videos, or web content.
struct FileUploadPreviewFileViewer: View {

    // MARK: - Properties

    let filename: String
    let fileDetails: FileUploadDetails
    @Binding var isPresented: Bool
    @State private var showNavigationBar = true

    // MARK: - View

    var body: some View {
        NavigationView {
            ZStack {
                switch self.fileDetails.previewViewerType {
                case .image:
                    FileUploadPreviewImageViewer(url: self.fileDetails.url)
                case .video:
                    FileUploadPreviewVideoViewer(url: self.fileDetails.url)
                case .pdf:
                    FileUploadPreviewPDFViewer(url: self.fileDetails.url)
                case .webview:
                    FileUploadPreviewWebViewer(url: self.fileDetails.url)
                }
            }
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .navigationTitle(self.filename)
            .toolbar {
                ToolbarItem(placement: .closePlacement) {
                    Button(action: {
                        self.isPresented = false
                    }) {
                        Image(spark: \.cross)
                    }
                    .tint(.primary)
                }
            }
            .toolbar(self.showNavigationBar ? .visible : .hidden)
            #if os(iOS)
            .ignoresSafeArea()
            #endif
            .onTapGesture {
                withOptionalAnimation {
                    self.showNavigationBar.toggle()
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 600, minHeight: 400)
        #endif
    }
}

// MARK: - Extension

private extension ToolbarItemPlacement {

    // MARK: - Properties

    static var closePlacement: Self {
        #if os(macOS)
        return .cancellationAction
        #else
        return .topBarTrailing
        #endif
    }
}
