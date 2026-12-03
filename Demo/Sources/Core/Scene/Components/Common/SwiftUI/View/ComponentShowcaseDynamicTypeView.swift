//
//  ComponentShowcaseDynamicTypeView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The component displayed with several dynamic type sizes.
struct ComponentShowcaseDynamicTypeView<Content: View>: View {

    // MARK: - Properties

    @ViewBuilder let content: () -> Content

    private let sizes: [DynamicTypeSize] = [
        .xSmall,
        .large,
        .xxxLarge,
        .accessibility2,
        .accessibility5
    ]

    // MARK: - View

    var body: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .bottom, spacing: .medium) {
                ForEach(self.sizes, id: \.self) { size in
                    VStack(spacing: .small) {
                        self.content()
                            .dynamicTypeSize(size)
                            .padding(.all, .medium)
                            .frame(minWidth: 100, minHeight: 100)
                            .background(Color.demoSecondaryGroupedBackground)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))

                        Text(size.showcaseName)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

// MARK: - Extension

private extension DynamicTypeSize {

    var showcaseName: String {
        return switch self {
        case .xSmall: "XS"
        case .small: "S"
        case .medium: "M"
        case .large: .showcaseSizeDefault
        case .xLarge: "XL"
        case .xxLarge: "XXL"
        case .xxxLarge: "XXXL"
        case .accessibility1: "AX1"
        case .accessibility2: "AX2"
        case .accessibility3: "AX3"
        case .accessibility4: "AX4"
        case .accessibility5: "AX5"
        @unknown default: "Unknown"
        }
    }
}
