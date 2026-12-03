//
//  ColorSectionSupportViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionSupportViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsSupport) {
        self.name = "Support"
        self.itemViewModels = [
            [
                .init(group: "support", name: "support", colorToken: color.support),
                .init(group: "support", name: "onSupport", colorToken: color.onSupport),
                .init(group: "support", name: "supportVariant", colorToken: color.supportVariant),
                .init(group: "support", name: "onSupportVariant", colorToken: color.onSupportVariant),
                .init(group: "support", name: "supportContainer", colorToken: color.supportContainer),
                .init(group: "support", name: "onSupportContainer", colorToken: color.onSupportContainer)
            ]
        ]
    }
}
