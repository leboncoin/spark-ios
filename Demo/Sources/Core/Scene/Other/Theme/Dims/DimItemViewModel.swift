//
//  DimItemViewModel.swift
//  SparkDemo
//
//  Created by louis.borlee on 22/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct DimItemViewModel: ThemeTokenItem {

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
                .init(label: .themeOpacity, icon: "circle.lefthalf.filled", value: "\(Int(value * 100))%")
            ],
            codeSyntaxes: [
                .init(title: "SwiftUI", code: "view.opacity(theme.dims.\(name))"),
                .init(title: "UIKit", code: "view.alpha = theme.dims.\(name)")
            ]
        )
    }
}
