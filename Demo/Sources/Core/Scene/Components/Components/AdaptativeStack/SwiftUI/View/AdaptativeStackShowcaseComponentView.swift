//
//  AdaptativeStackShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The Spark adaptive stack built from an ``AdaptativeStackShowcaseModel``.
struct AdaptativeStackShowcaseComponentView: View {

    // MARK: - Properties

    let model: AdaptativeStackShowcaseModel

    // MARK: - View

    var body: some View {
        self.stack()
            .accessibilityLabel(self.model.accessibilityLabel.value)
            .padding(4)
            // Display the frame of the stack to show the alignment
            .overlay {
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.secondary, style: .init(lineWidth: 1, dash: [4]))
            }
    }

    // MARK: - Stack

    @ViewBuilder
    private func stack() -> some View {
        switch (self.model.axis, self.model.showAccessibilityStack) {
        // Horizontal, automatic accessibility stack
        case (.horizontal, nil):
            SparkAdaptiveStack(
                axis: .horizontal,
                alignment: self.model.alignment.swiftUI,
                spacing: self.model.spacing,
                accessibilityAlignment: self.model.accessibilityAlignment.swiftUI,
                accessibilitySpacing: self.model.accessibilitySpacing,
                content: self.content
            )

        // Vertical, automatic accessibility stack
        case (.vertical, nil):
            SparkAdaptiveStack(
                axis: .vertical,
                alignment: self.model.alignment.swiftUI,
                spacing: self.model.spacing,
                accessibilityAlignment: self.model.accessibilityAlignment.swiftUI,
                accessibilitySpacing: self.model.accessibilitySpacing,
                content: self.content
            )

        // Horizontal, custom accessibility stack
        case (.horizontal, let showAccessibilityStack?):
            SparkAdaptiveStack(
                axis: .horizontal,
                alignment: self.model.alignment.swiftUI,
                spacing: self.model.spacing,
                accessibilityAlignment: self.model.accessibilityAlignment.swiftUI,
                accessibilitySpacing: self.model.accessibilitySpacing,
                showAccessibilityStack: showAccessibilityStack,
                content: self.content
            )

        // Vertical, custom accessibility stack
        case (.vertical, let showAccessibilityStack?):
            SparkAdaptiveStack(
                axis: .vertical,
                alignment: self.model.alignment.swiftUI,
                spacing: self.model.spacing,
                accessibilityAlignment: self.model.accessibilityAlignment.swiftUI,
                accessibilitySpacing: self.model.accessibilitySpacing,
                showAccessibilityStack: showAccessibilityStack,
                content: self.content
            )
        }
    }

    @ViewBuilder
    private func content() -> some View {
        Text(self.model.text1)
            .font(.title)
        Text(self.model.text2)
        Text(self.model.text3)
            .font(.caption)
    }
}
