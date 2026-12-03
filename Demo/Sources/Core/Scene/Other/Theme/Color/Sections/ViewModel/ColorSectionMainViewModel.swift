//
//  ColorSectionMainViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionMainViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsMain) {
        self.name = "Main"
        self.itemViewModels = [
            [
                .init(group: "main", name: "main", colorToken: color.main),
                .init(group: "main", name: "onMain", colorToken: color.onMain),
                .init(group: "main", name: "mainVariant", colorToken: color.mainVariant),
                .init(group: "main", name: "onMainVariant", colorToken: color.onMainVariant),
                .init(group: "main", name: "mainContainer", colorToken: color.mainContainer),
                .init(group: "main", name: "onMainContainer", colorToken: color.onMainContainer)
            ]
        ]
    }
}
