//
//  DropShadowItemViewModel.swift
//  SparkDemo
//
//  Created by louis.borlee on 30/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import Foundation

struct DropShadowItemViewModel: ThemeTokenItem {

    // MARK: - Properties

    let name: String
    let shadow: any ElevationShadow
    let detail: ThemeTokenDetail

    var id: String {
        self.name
    }

    // MARK: - Initialization

    /// - Parameters:
    ///   - name: the name of the shadow.
    ///   - tokenPath: the token path used by the code syntax (e.g. "dropShadow.small").
    ///   - shadow: the shadow token.
    init(
        name: String,
        tokenPath: String,
        shadow: any ElevationShadow
    ) {
        self.name = name
        self.shadow = shadow

        let token = "theme.elevation.\(tokenPath)"
        self.detail = .init(
            title: name,
            infos: [
                .init(label: .themeOffset, icon: "move.3d", value: "x: \(shadow.offset.x), y: \(shadow.offset.y)"),
                .init(label: .themeBlur, icon: "aqi.medium", value: "\(shadow.blur)"),
                .init(label: .themeOpacity, icon: "circle.lefthalf.filled", value: "\(shadow.opacity)")
            ],
            codeSyntaxes: [
                .init(title: "SwiftUI", code: "view.shadow(\(token))"),
                .init(title: "UIKit", code: "view.applyShadow(\(token))")
            ]
        )
    }
}
