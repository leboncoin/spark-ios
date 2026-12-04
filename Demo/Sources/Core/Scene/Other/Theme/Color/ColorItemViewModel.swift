//
//  ColorItemViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct ColorItemViewModel: ThemeTokenItem, Hashable {

    // MARK: - Properties

    let id: String
    let name: String
    let color: Color
    let detail: ThemeTokenDetail

    // MARK: - Initialization

    /// - Parameters:
    ///   - group: the colors group accessor (*base* for *theme.colors.base*).
    ///   - name: the color token accessor.
    init(group: String,
         name: String,
         colorToken: any ColorToken) {
        self.id = "\(group).\(name)"
        self.name = name
        self.color = colorToken.color

        let path = "theme.colors.\(group).\(name)"

        self.detail = .init(
            title: self.id,
            infos: ColorAppearance.allCases.map { appearance in
                .init(
                    label: appearance.title,
                    icon: appearance.icon,
                    value: appearance.hex(of: colorToken.color)
                )
            },
            codeSyntaxes: [
                .init(title: "SwiftUI", code: "let color = \(path).color"),
                .init(title: "UIKit", code: "let color = \(path).uiColor")
            ]
        )
    }

    // MARK: - Hashable

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id && lhs.color == rhs.color
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(self.id)
    }
}
