//
//  ColorSectionAIViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 02/06/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

struct ColorSectionAIViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initailization

    init(color: any ColorsAI) {
        self.name = "AI"
        self.itemViewModels = [
            [
                .init(group: "ai", name: "ai", colorToken: color.ai),
                .init(group: "ai", name: "onAI", colorToken: color.onAI),
                .init(group: "ai", name: "aiContainer", colorToken: color.aiContainer),
                .init(group: "ai", name: "onAIContainer", colorToken: color.onAIContainer)
            ]
        ]
    }
}
