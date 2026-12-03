//
//  FileUploadShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The list of the file upload sub components.
/// Each one opens its documentation page (or its demo view when there is no documentation page).
struct FileUploadShowcaseView: View {

    // MARK: - View

    var body: some View {
        List {
            ForEach(FileUploadComponents.allCases, id: \.rawValue) { component in
                NavigationLink(component.name, value: component)
            }
        }
        .navigationDestination(for: FileUploadComponents.self, destination: { component in
            switch component {
            case .button: FileUploadButtonShowcaseView()
            case .dropzone: FileUploadDropzoneShowcaseView()
            case .preview: FileUploadPreviewShowcaseView()
            case .previewGroup: FileUploadPreviewGroupComponentView()
            case .all: FileUploadComponentView()
            }
        })
    }
}

#Preview {
    FileUploadShowcaseView()
}
