//
//  ComponentShowcaseCodeSidebarView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The right panel of the documentation page, with the code of the selected property.
struct ComponentShowcaseCodeSidebarView: View {

    // MARK: - Properties

    let code: ComponentShowcaseCode?

    // MARK: - View

    var body: some View {
        ScrollView(.vertical) {
            if let code {
                VStack(alignment: .leading, spacing: .medium) {
                    Text(code.title)
                        .font(.title3)
                        .bold()

                    ComponentShowcaseCodeView(code: code.code)
                }
                .padding(.all, .medium)
            }
        }
        .overlay {
            if self.code == nil {
                Text(String.showcaseNoPropertySelected)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.all, .medium)
            }
        }
    }
}

// MARK: - Model

/// The code of a property, published by ``ComponentShowcasePropertyView``.
struct ComponentShowcaseCode: Identifiable, Equatable {

    // MARK: - Properties

    let title: String
    let code: String
    let value: String

    var id: String {
        self.title
    }

    // MARK: - Equatable

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.title == rhs.title && lhs.code == rhs.code && lhs.value == rhs.value
    }
}

// MARK: - Preference Key

struct ComponentShowcaseCodePreferenceKey: PreferenceKey {

    // MARK: - Properties

    static let defaultValue: [ComponentShowcaseCode] = []

    // MARK: - Methods

    static func reduce(value: inout [ComponentShowcaseCode], nextValue: () -> [ComponentShowcaseCode]) {
        value.append(contentsOf: nextValue())
    }
}

// MARK: - Environment

extension EnvironmentValues {

    /// The identifier (title) of the property whose code is displayed in the right panel.
    @Entry var showcaseSelectedCodeID: Binding<String?> = .constant(nil)
}
