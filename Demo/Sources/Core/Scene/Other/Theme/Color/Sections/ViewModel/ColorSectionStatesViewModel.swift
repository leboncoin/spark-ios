//
//  ColorSectionStatesViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionStatesViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsStates) {
        self.name = "States"
        self.itemViewModels = [
            [
                .init(group: "states", name: "mainPressed", colorToken: color.mainPressed),
                .init(group: "states", name: "mainVariantPressed", colorToken: color.mainVariantPressed),
                .init(group: "states", name: "mainContainerPressed", colorToken: color.mainContainerPressed),
                .init(group: "states", name: "supportPressed", colorToken: color.supportPressed),
                .init(group: "states", name: "supportVariantPressed", colorToken: color.supportVariantPressed),
                .init(group: "states", name: "supportContainerPressed", colorToken: color.supportContainerPressed),
                .init(group: "states", name: "accentPressed", colorToken: color.accentPressed),
                .init(group: "states", name: "accentVariantPressed", colorToken: color.accentVariantPressed),
                .init(group: "states", name: "accentContainerPressed", colorToken: color.accentContainerPressed),
                .init(group: "states", name: "surfacePressed", colorToken: color.surfacePressed),
                .init(group: "states", name: "surfaceInversePressed", colorToken: color.surfaceInversePressed),
                .init(group: "states", name: "surfaceDarkPressed", colorToken: color.surfaceDarkPressed),
                .init(group: "states", name: "successPressed", colorToken: color.successPressed),
                .init(group: "states", name: "successContainerPressed", colorToken: color.successContainerPressed),
                .init(group: "states", name: "alertPressed", colorToken: color.alertPressed),
                .init(group: "states", name: "alertContainerPressed", colorToken: color.alertContainerPressed),
                .init(group: "states", name: "errorPressed", colorToken: color.errorPressed),
                .init(group: "states", name: "errorContainerPressed", colorToken: color.errorContainerPressed),
                .init(group: "states", name: "infoPressed", colorToken: color.infoPressed),
                .init(group: "states", name: "infoContainerPressed", colorToken: color.infoContainerPressed),
                .init(group: "states", name: "neutralPressed", colorToken: color.neutralPressed),
                .init(group: "states", name: "neutralContainerPressed", colorToken: color.neutralContainerPressed),
                .init(group: "states", name: "aiPressed", colorToken: color.aiPressed),
                .init(group: "states", name: "aiContainerPressed", colorToken: color.aiContainerPressed),
                .init(group: "states", name: "focusPressed", colorToken: color.focusPressed),
                .init(group: "states", name: "focusContainerPressed", colorToken: color.focusContainerPressed),
                .init(group: "states", name: "newPressed", colorToken: color.newPressed),
                .init(group: "states", name: "newContainerPressed", colorToken: color.newContainerPressed),
                .init(group: "states", name: "businessPressed", colorToken: color.businessPressed),
                .init(group: "states", name: "businessContainerPressed", colorToken: color.businessContainerPressed),
                .init(group: "states", name: "servicePressed", colorToken: color.servicePressed),
                .init(group: "states", name: "serviceContainerPressed", colorToken: color.serviceContainerPressed)
            ]
        ]
    }
}
