//
//  AvatarShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentAvatar

/// The values used to display an avatar in the documentation page.
@Observable
final class AvatarShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var type: AvatarType = .default
    var source: AvatarSource = .default
    var urlContainsImage: Bool = true
    var size: AvatarSize = .default
    var cornerType: AvatarCornerType?
    var isAction: Bool = false
    var actionType: AvatarActionType = .add
    var badgeIntent: BadgeIntent = .success
    var isBorder: Bool = false
    var username: String = "Bad cop"

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        source: AvatarSource = .default,
        urlContainsImage: Bool = true,
        size: AvatarSize = .default,
        cornerType: AvatarCornerType? = nil,
        isAction: Bool = false
    ) {
        self.init()
        self.source = source
        self.urlContainsImage = urlContainsImage
        self.size = size
        self.cornerType = cornerType
        self.isAction = isAction
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? AvatarShowcaseModel else {
            return
        }

        self.type = model.type
        self.source = model.source
        self.urlContainsImage = model.urlContainsImage
        self.size = model.size
        self.cornerType = model.cornerType
        self.isAction = model.isAction
        self.actionType = model.actionType
        self.badgeIntent = model.badgeIntent
        self.isBorder = model.isBorder
        self.username = model.username
    }
}
