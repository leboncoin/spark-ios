//
//  AvatarShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentAvatar

/// The documentation page of the avatar, with one section for each property.
/// The Spark avatar is implemented directly by ``AvatarShowcaseComponentView``.
struct AvatarShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = AvatarShowcaseModel
    typealias Code = AvatarShowcaseCode

    // MARK: - Properties

    /// The model of the playground avatar, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .avatarTitle,
            documentationLinks: AvatarDocumentationLinks(),
            interaction: self.model.isAction ? .action : nil,
            componentView: {
                AvatarShowcaseComponentView(model: self.model)
            },
            configurationView: {
                AvatarShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension AvatarShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.cornerPropertiesView()
        self.badgePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Type
        self.property(
            title: .avatarTypeTitle,
            description: .avatarTypeDescription,
            keyPath: \.type,
            values: AvatarType.allCases
        )

        // Source
        self.property(
            title: .avatarSourceTitle,
            description: .avatarSourceDescription,
            keyPath: \.source,
            values: AvatarSource.allCases
        )

        // URL contains image
        self.property(
            title: .avatarUrlContainsImageTitle,
            description: .avatarUrlContainsImageDescription,
            model: Model(source: .url),
            keyPath: \.urlContainsImage,
            values: [true, false],
            valueName: Self.boolName
        )

    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Size
        self.property(
            title: .avatarSizeTitle,
            description: .avatarSizeDescription,
            keyPath: \.size,
            values: AvatarSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Border
        self.property(
            title: .avatarBorderTitle,
            description: .avatarBorderDescription,
            keyPath: \.isBorder,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.isBorder] }
        )

        // Placeholder (username initials)
        self.property(
            title: .avatarPlaceholderTitle,
            description: .avatarPlaceholderDescription,
            model: Model(source: .url, urlContainsImage: false),
            keyPath: \.username,
            values: nil,
            valueName: { $0 }
        )
    }

    @ViewBuilder
    func cornerPropertiesView() -> some View {
        // Corner type
        self.property(
            title: .avatarCornerTypeTitle,
            description: .avatarCornerTypeDescription,
            model: Model(size: .xxl, isAction: true),
            keyPath: \.cornerType,
            values: [nil] + AvatarCornerType.allCases,
            valueName: { $0?.rawValue ?? .showcaseNone },
            modifiers: { $0.cornerType == .button ? [.size, .actionType] : [.size] }
        )

        // Action
        self.property(
            title: .avatarActionTitle,
            description: .avatarActionDescription,
            keyPath: \.isAction,
            values: [false, true],
            valueName: Self.boolName
        )

        // Action type
        self.property(
            title: .avatarActionTypeTitle,
            description: .avatarActionTypeDescription,
            model: Model(size: .xxl, cornerType: .button, isAction: true),
            keyPath: \.actionType,
            values: AvatarActionType.allCases,
            modifiers: { _ in [.size, .actionType] }
        )

    }

    @ViewBuilder
    func badgePropertiesView() -> some View {
        // Badge intent
        self.property(
            title: .avatarBadgeIntentTitle,
            description: .avatarBadgeIntentDescription,
            model: Model(cornerType: .badge),
            keyPath: \.badgeIntent,
            values: BadgeIntent.allCases,
            modifiers: { _ in [.badgeIntent] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Enabled
        self.property(
            title: .showcaseEnabledTitle,
            description: .showcaseEnabledDescription,
            model: Model(isAction: true),
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
        )
    }

    // MARK: - Property

    /// - Parameters:
    ///   - model: The model with the other required properties set.
    ///   - keyPath: The documented property.
    ///   - values: All the values displayed side by side. If *nil*, only the selected value is displayed.
    ///   - modifiers: The modifiers added in the code.
    func property<Value: Hashable>(
        title: String,
        description: String,
        model: Model = .init(),
        keyPath: WritableKeyPath<Model, Value>,
        values: [Value]?,
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                AvatarShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }

    static func boolName(_ value: Bool) -> String {
        value ? .yes : .no
    }
}
