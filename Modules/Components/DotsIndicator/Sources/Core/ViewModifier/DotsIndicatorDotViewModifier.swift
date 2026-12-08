//
//  DotsIndicatorDotViewModifier.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct DotsIndicatorDotViewModifier: ViewModifier {

    // MARK: - Properties

    let progress: CGFloat

    @Environment(\.theme) private var theme
    @Environment(\.dotsIndicatorSize) private var size
    @Environment(\.dotsIndicatorIntent) private var intent

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .foregroundStyle(self.theme.colors.dot(intent: self.intent, progress: self.progress))
            .sparkFrame(
                width: self.theme.size.dotWidth(size: self.size, progress: self.progress),
                height: self.theme.size.dotHeight(size: self.size)
            )
            .sparkCornerRadius(self.theme.border.radius)
    }
}

extension View {

    func dotsIndicatorDot(progress: CGFloat) -> some View {
        self.modifier(DotsIndicatorDotViewModifier(progress: progress))
    }
}
