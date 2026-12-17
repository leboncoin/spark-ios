//
//  ProgressTrackerGetColorsUseCaseDeprecated.swift
//  SparkComponentProgressTracker
//
//  Created by Michael Zimmermann on 11.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import SparkTheming

// sourcery: AutoMockable
protocol ProgressTrackerGetColorsUseCaseableDeprecated {
    func execute(colors: any Colors,
                 intent: ProgressTrackerIntent,
                 variant: ProgressTrackerVariant,
                 state: ProgressTrackerStateDeprecated) -> ProgressTrackerColorsDeprecated
}

/// A use case that returns the color of the progress tracker indicator.
struct ProgressTrackerGetColorsUseCaseDeprecated: ProgressTrackerGetColorsUseCaseableDeprecated {

    // MARK: - Properties
    let getTintedColorsUseCase: any ProgressTrackerGetVariantColorsUseCaseableDeprecated
    let getOutlinedColorsUseCase: any ProgressTrackerGetVariantColorsUseCaseableDeprecated

    // MARK: - Initialization
    init(
        getTintedColorsUseCase: any ProgressTrackerGetVariantColorsUseCaseableDeprecated = ProgressTrackerGetTintedColorsUseCaseDeprecated(),
        getOutlinedColorsUseCase: any ProgressTrackerGetVariantColorsUseCaseableDeprecated = ProgressTrackerGetOutlinedColorsUseCaseDeprecated()) {
        self.getTintedColorsUseCase = getTintedColorsUseCase
        self.getOutlinedColorsUseCase = getOutlinedColorsUseCase
    }

    // MARK: Execute
    /// Returns the colors of the progress tracker indicator
    func execute(
        colors: any Colors,
        intent: ProgressTrackerIntent,
        variant: ProgressTrackerVariant,
        state: ProgressTrackerStateDeprecated) -> ProgressTrackerColorsDeprecated {
            switch variant {
            case .outlined: return self.getOutlinedColorsUseCase.execute(colors: colors, intent: intent, state: state)
            case .tinted: return self.getTintedColorsUseCase.execute(colors: colors, intent: intent, state: state)
            }
    }
}
