//
//  AwarenessCardShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentCard
@_spi(SI_SPI) import SparkComponentButton
@_spi(SI_SPI) import SparkComponentTextLink

/// The Spark awareness card built from an ``AwarenessCardShowcaseModel``.
struct AwarenessCardShowcaseComponentView: View {

    // MARK: - Properties

    let model: AwarenessCardShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.awarenessCard()
            .fixedSize(horizontal: false, vertical: true)
            .sparkTheme(self.theme)
            .sparkCardIntent(self.model.intent)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("AwarenessCard"), showAlert: self.$isAlertPresented)
    }

    // MARK: - Awareness Card

    @ViewBuilder
    private func awarenessCard() -> some View {
        let icon = Image(icon: self.model.icon)

        switch (self.model.contentType, self.model.isCustomContent, self.model.action) {
        // Title, string, no action
        case (.title, false, nil):
            SparkAwarenessCard(
                icon: icon,
                title: self.model.title
            )

        // Title, string, with action
        case (.title, false, let action?):
            SparkAwarenessCard(
                icon: icon,
                title: self.model.title,
                actionLabel: {
                    self.actionLabel(action)
                }
            )

        // Title, label, no action
        case (.title, true, nil):
            SparkAwarenessCard(
                icon: icon,
                titleLabel: {
                    self.titleLabel()
                }
            )

        // Title, label, with action
        case (.title, true, let action?):
            SparkAwarenessCard(
                icon: icon,
                titleLabel: {
                    self.titleLabel()
                },
                actionLabel: {
                    self.actionLabel(action)
                }
            )

        // Description, string, no action
        case (.description, false, nil):
            SparkAwarenessCard(
                icon: icon,
                description: self.model.description
            )

        // Description, string, with action
        case (.description, false, let action?):
            SparkAwarenessCard(
                icon: icon,
                description: self.model.description,
                actionLabel: {
                    self.actionLabel(action)
                }
            )

        // Description, label, no action
        case (.description, true, nil):
            SparkAwarenessCard(
                icon: icon,
                descriptionLabel: {
                    self.descriptionLabel()
                }
            )

        // Description, label, with action
        case (.description, true, let action?):
            SparkAwarenessCard(
                icon: icon,
                descriptionLabel: {
                    self.descriptionLabel()
                },
                actionLabel: {
                    self.actionLabel(action)
                }
            )

        // Title and description, string, no action
        case (.all, false, nil):
            SparkAwarenessCard(
                icon: icon,
                title: self.model.title,
                description: self.model.description
            )

        // Title and description, string, with action
        case (.all, false, let action?):
            SparkAwarenessCard(
                icon: icon,
                title: self.model.title,
                description: self.model.description,
                actionLabel: {
                    self.actionLabel(action)
                }
            )

        // Title and description, label, no action
        case (.all, true, nil):
            SparkAwarenessCard(
                icon: icon,
                titleLabel: {
                    self.titleLabel()
                },
                descriptionLabel: {
                    self.descriptionLabel()
                }
            )

        // Title and description, label, with action
        case (.all, true, let action?):
            SparkAwarenessCard(
                icon: icon,
                titleLabel: {
                    self.titleLabel()
                },
                descriptionLabel: {
                    self.descriptionLabel()
                },
                actionLabel: {
                    self.actionLabel(action)
                }
            )
        }
    }

    // MARK: - Custom Views

    @ViewBuilder
    private func titleLabel() -> some View {
        VStack(alignment: .leading) {
            Text(self.model.title)
            Text(self.model.titleSecondText)
                .bold()
                .foregroundStyle(.green)
        }
    }

    @ViewBuilder
    private func descriptionLabel() -> some View {
        VStack(alignment: .leading) {
            Text(self.model.description)
            Text(self.model.descriptionSecondText)
                .bold()
                .foregroundStyle(.green)
        }
    }

    @ViewBuilder
    private func actionLabel(_ action: AwarenessCardActionType) -> some View {
        switch action {
        case .button:
            SparkButton("Take Action", action: { self.isAlertPresented = true })

        case .textLink:
            SparkTextLink("Learn More", action: { self.isAlertPresented = true })
        }
    }
}
