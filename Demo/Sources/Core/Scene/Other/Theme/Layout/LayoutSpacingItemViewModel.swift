//
//  LayoutSpacingItemViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct LayoutSpacingItemViewModel: ThemeTokenItem {

    // MARK: - Properties

    let name: String
    let value: CGFloat
    let detail: ThemeTokenDetail

    var id: String {
        self.name
    }

    // MARK: - Initialization

    init(name: String,
         value: CGFloat) {
        self.name = name
        self.value = value
        self.detail = .init(
            title: name,
            infos: [
                .init(label: .themeSpacing, icon: "arrow.left.and.right", value: "\(Int(value))px")
            ],
            codeSyntaxes: [
                .init(
                    title: "SwiftUI",
                    code: """
                    SparkVStack(spacing: theme.layout.spacing.\(name)) {
                        ...
                    }
                    .sparkPadding(theme.layout.spacing.\(name))
                    """
                ),
                .init(title: "UIKit", code: "stackView.spacing = theme.layout.spacing.\(name)")
            ]
        )
    }
}
