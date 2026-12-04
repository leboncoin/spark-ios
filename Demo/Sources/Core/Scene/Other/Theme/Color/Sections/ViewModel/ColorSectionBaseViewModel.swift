//
//  ColorSectionBaseViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionBaseViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsBase) {
        self.name = "Base"
        self.itemViewModels = [
            [
                .init(group: "base", name: "background", colorToken: color.background),
                .init(group: "base", name: "onBackground", colorToken: color.onBackground),
                .init(group: "base", name: "backgroundVariant", colorToken: color.backgroundVariant),
                .init(group: "base", name: "onBackgroundVariant", colorToken: color.onBackgroundVariant),
                .init(group: "base", name: "surface", colorToken: color.surface),
                .init(group: "base", name: "onSurface", colorToken: color.onSurface),
                .init(group: "base", name: "surfaceInverse", colorToken: color.surfaceInverse),
                .init(group: "base", name: "onSurfaceInverse", colorToken: color.onSurfaceInverse),
                .init(group: "base", name: "surfaceDark", colorToken: color.surfaceDark),
                .init(group: "base", name: "onSurfaceDark", colorToken: color.onSurfaceDark),
                .init(group: "base", name: "outline", colorToken: color.outline),
                .init(group: "base", name: "outlineHigh", colorToken: color.outlineHigh),
                .init(group: "base", name: "overlay", colorToken: color.overlay),
                .init(group: "base", name: "onOverlay", colorToken: color.onOverlay)
            ]
        ]
    }
}
