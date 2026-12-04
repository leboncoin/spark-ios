//
//  ColorSectionAccentViewModel.swift
//  SparkDemo
//
//  Created by louis.borlee on 01/08/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionAccentViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsAccent) {
        self.name = "Accent"
        self.itemViewModels = [
            [
                .init(group: "accent", name: "accent", colorToken: color.accent),
                .init(group: "accent", name: "onAccent", colorToken: color.onAccent),
                .init(group: "accent", name: "accentVariant", colorToken: color.accentVariant),
                .init(group: "accent", name: "onAccentVariant", colorToken: color.onAccentVariant),
                .init(group: "accent", name: "accentContainer", colorToken: color.accentContainer),
                .init(group: "accent", name: "onAccentContainer", colorToken: color.onAccentContainer)
            ]
        ]
    }
}
