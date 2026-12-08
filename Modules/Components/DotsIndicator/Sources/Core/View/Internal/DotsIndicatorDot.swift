//
//  DotsIndicatorDot.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// A dot of the dots indicator, from inactive (progress **0**) to active (progress **1**).
struct DotsIndicatorDot: View {

    // MARK: - Properties

    let progress: CGFloat

    // MARK: - View

    var body: some View {
        Rectangle()
            .dotsIndicatorDot(progress: self.progress)
    }
}
