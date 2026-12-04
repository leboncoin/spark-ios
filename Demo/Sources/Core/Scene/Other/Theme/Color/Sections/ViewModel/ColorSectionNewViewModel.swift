//
//  ColorSectionNewViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/08/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

struct ColorSectionNewViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initailization

    init(color: any ColorsNew) {
        self.name = "New"
        self.itemViewModels = [
            [
                .init(group: "new", name: "new", colorToken: color.new),
                .init(group: "new", name: "onNew", colorToken: color.onNew),
                .init(group: "new", name: "newContainer", colorToken: color.newContainer),
                .init(group: "new", name: "onNewContainer", colorToken: color.onNewContainer)
            ]
        ]
    }
}
