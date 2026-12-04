//
//  ComponentShowcaseSectionView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A section of the documentation page, with a title, an optional description and a content.
struct ComponentShowcaseSectionView<Content: View>: View {

    // MARK: - Properties

    let title: String
    let description: String?
    private let content: () -> Content

    // MARK: - Initialization

    init(
        title: String,
        description: String? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.description = description
        self.content = content
    }

    // MARK: - View

    var body: some View {
        VStack(alignment: .leading, spacing: .medium) {
            VStack(alignment: .leading, spacing: .xSmall) {
                Text(self.title)
                    .font(.title2)
                    .bold()

                if let description {
                    Text(description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            self.content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// The box containing a centered component.
struct ComponentShowcasePreviewView<Content: View>: View {

    // MARK: - Properties

    @ViewBuilder let content: () -> Content

    // MARK: - View

    var body: some View {
        self.content()
            .padding(.all, .large)
            .frame(maxWidth: .infinity, minHeight: 120)
            .background(Color.demoSecondaryGroupedBackground)
            .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
    }
}
