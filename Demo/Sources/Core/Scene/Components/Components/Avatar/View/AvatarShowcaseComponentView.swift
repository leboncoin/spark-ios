//
//  AvatarShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentAvatar

/// The Spark avatar (user or company) built from an ``AvatarShowcaseModel``.
struct AvatarShowcaseComponentView: View {

    // MARK: - Properties

    let model: AvatarShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    // MARK: - View

    var body: some View {
        self.avatar()
            .sparkTheme(self.theme)
            .sparkAvatarSize(self.model.size)
            .sparkAvatarActionType(self.model.cornerType == .button ? self.model.actionType : nil)
            .sparkAvatarIsBorder(self.model.isBorder)
            .sparkBadgeIntent(self.model.badgeIntent)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("Avatar"), showAlert: self.$isAlertPresented)
    }

    @ViewBuilder
    private func avatar() -> some View {
        switch self.model.type {
        case .user: self.userAvatar()
        case .company: self.companyAvatar()
        }
    }

    // MARK: - User Avatar

    @ViewBuilder
    private func userAvatar() -> some View {
        let url: URL = .avatarUserURL(urlContainsImage: self.model.urlContainsImage)

        switch (self.model.source, self.model.cornerType, self.model.isAction) {
        // Image source, no corner, no action
        case (.image, nil, false):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username
            )

        // Image source, no corner, with action
        case (.image, nil, true):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            )

        // Image source, badge corner, no action
        case (.image, .badge, false):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username
            ) {
                SparkBadge()
            }

        // Image source, badge corner, with action
        case (.image, .badge, true):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            ) {
                SparkBadge()
            }

        // Image source, button corner, no action
        case (.image, .button, false):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username
            )

        // Image source, button corner, with action
        case (.image, .button, true):
            SparkUserAvatar(
                image: Image(.user),
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            )

        // URL source, no corner, no action
        case (.url, nil, false):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username
            )

        // URL source, no corner, with action
        case (.url, nil, true):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            )

        // URL source, badge corner, no action
        case (.url, .badge, false):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username
            ) {
                SparkBadge()
            }

        // URL source, badge corner, with action
        case (.url, .badge, true):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            ) {
                SparkBadge()
            }

        // URL source, button corner, no action
        case (.url, .button, false):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username
            )

        // URL source, button corner, with action
        case (.url, .button, true):
            SparkUserAvatar(
                url: url,
                placeholder: self.model.username,
                action: { self.isAlertPresented = true }
            )
        }
    }

    // MARK: - Company Avatar

    @ViewBuilder
    private func companyAvatar() -> some View {
        let url: URL = .avatarCompanyURL(urlContainsImage: self.model.urlContainsImage)

        switch (self.model.source, self.model.cornerType, self.model.isAction) {
        // Image source, no corner, no action
        case (.image, nil, false):
            SparkCompanyAvatar(image: Image(.logo))

        // Image source, no corner, with action
        case (.image, nil, true):
            SparkCompanyAvatar(
                image: Image(.logo),
                action: { self.isAlertPresented = true }
            )

        // Image source, badge corner, no action
        case (.image, .badge, false):
            SparkCompanyAvatar(image: Image(.logo)) {
                SparkBadge()
            }

        // Image source, badge corner, with action
        case (.image, .badge, true):
            SparkCompanyAvatar(
                image: Image(.logo),
                action: { self.isAlertPresented = true }
            ) {
                SparkBadge()
            }

        // Image source, button corner, no action
        case (.image, .button, false):
            SparkCompanyAvatar(image: Image(.logo))

        // Image source, button corner, with action
        case (.image, .button, true):
            SparkCompanyAvatar(
                image: Image(.logo),
                action: { self.isAlertPresented = true }
            )

        // URL source, no corner, no action
        case (.url, nil, false):
            SparkCompanyAvatar(url: url)

        // URL source, no corner, with action
        case (.url, nil, true):
            SparkCompanyAvatar(
                url: url,
                action: { self.isAlertPresented = true }
            )

        // URL source, badge corner, no action
        case (.url, .badge, false):
            SparkCompanyAvatar(url: url) {
                SparkBadge()
            }

        // URL source, badge corner, with action
        case (.url, .badge, true):
            SparkCompanyAvatar(
                url: url,
                action: { self.isAlertPresented = true }
            ) {
                SparkBadge()
            }

        // URL source, button corner, no action
        case (.url, .button, false):
            SparkCompanyAvatar(url: url)

        // URL source, button corner, with action
        case (.url, .button, true):
            SparkCompanyAvatar(
                url: url,
                action: { self.isAlertPresented = true }
            )
        }
    }
}
