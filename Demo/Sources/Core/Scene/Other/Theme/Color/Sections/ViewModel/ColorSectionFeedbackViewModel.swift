//
//  ColorSectionFeedbackViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

struct ColorSectionFeedbackViewModel: ColorSectionViewModelable {

    // MARK: - Properties

    let name: String
    let itemViewModels: [[ColorItemViewModel]]

    // MARK: - Initialization

    init(color: any ColorsFeedback) {
        self.name = "Feedback"
        self.itemViewModels = [
            [
                .init(group: "feedback", name: "success", colorToken: color.success),
                .init(group: "feedback", name: "onSuccess", colorToken: color.onSuccess),
                .init(group: "feedback", name: "successContainer", colorToken: color.successContainer),
                .init(group: "feedback", name: "onSuccessContainer", colorToken: color.onSuccessContainer),
                .init(group: "feedback", name: "alert", colorToken: color.alert),
                .init(group: "feedback", name: "onAlert", colorToken: color.onAlert),
                .init(group: "feedback", name: "alertContainer", colorToken: color.alertContainer),
                .init(group: "feedback", name: "onAlertContainer", colorToken: color.onAlertContainer),
                .init(group: "feedback", name: "error", colorToken: color.error),
                .init(group: "feedback", name: "onError", colorToken: color.onError),
                .init(group: "feedback", name: "errorContainer", colorToken: color.errorContainer),
                .init(group: "feedback", name: "onErrorContainer", colorToken: color.onErrorContainer),
                .init(group: "feedback", name: "info", colorToken: color.info),
                .init(group: "feedback", name: "onInfo", colorToken: color.onInfo),
                .init(group: "feedback", name: "infoContainer", colorToken: color.infoContainer),
                .init(group: "feedback", name: "onInfoContainer", colorToken: color.onInfoContainer),
                .init(group: "feedback", name: "neutral", colorToken: color.neutral),
                .init(group: "feedback", name: "onNeutral", colorToken: color.onNeutral),
                .init(group: "feedback", name: "neutralContainer", colorToken: color.neutralContainer),
                .init(group: "feedback", name: "onNeutralContainer", colorToken: color.onNeutralContainer)
            ]
        ]
    }
}
