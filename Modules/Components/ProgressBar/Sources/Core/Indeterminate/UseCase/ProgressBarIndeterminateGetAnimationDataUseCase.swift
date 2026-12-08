//
//  ProgressBarIndeterminateGetAnimationDataUseCase.swift
//  SparkComponentProgressBar
//
//  Created by robin.lemaire on 29/09/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import Foundation

// sourcery: AutoMockable, AutoMockTest
protocol ProgressBarIndeterminateGetAnimationDataUseCaseable {
    func execute(
        type: ProgressBarIndeterminateAnimationType?,
        trackWidth: CGFloat
    ) -> ProgressBarIndeterminateAnimatedData
}

struct ProgressBarIndeterminateGetAnimationDataUseCase: ProgressBarIndeterminateGetAnimationDataUseCaseable {

    // MARK: - Methods

    func execute(
        type: ProgressBarIndeterminateAnimationType?,
        trackWidth: CGFloat
    ) -> ProgressBarIndeterminateAnimatedData {
        return .init(
            type: type,
            trackWidth: trackWidth,
            indicatorMaxWidthRatio: ProgressBarIndeterminateConstants.Animation.maxWidthRatio
        )
    }
}
