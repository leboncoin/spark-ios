//
//  ComponentShowcaseInteractionView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The section used to check the interaction of the component:
/// - **action**: tap the component, a popup is displayed,
/// - **selection**: the selected item(s) are displayed below the component.
struct ComponentShowcaseInteractionView<Content: View>: View {

    // MARK: - Properties

    let interaction: ComponentShowcaseInteraction
    @ViewBuilder let content: () -> Content

    // MARK: - View

    var body: some View {
        switch self.interaction {
        case .action:
            ComponentShowcaseSectionView(
                title: .showcaseAction,
                description: .showcaseActionDescription
            ) {
                ComponentShowcasePreviewView {
                    self.content()
                }
            }

        case .selection(let selectedValue):
            ComponentShowcaseSectionView(
                title: .showcaseSelection,
                description: .showcaseSelectionDescription
            ) {
                VStack(alignment: .leading, spacing: .medium) {
                    ComponentShowcasePreviewView {
                        self.content()
                    }

                    Text(String.showcaseSelectedValue(selectedValue() ?? .showcaseNone))
                        .font(.body.monospaced())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.all, .medium)
                        .background(Color.demoSecondaryGroupedBackground)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
                        .accessibilityAddTraits(.updatesFrequently)
                }
            }
        }
    }
}
