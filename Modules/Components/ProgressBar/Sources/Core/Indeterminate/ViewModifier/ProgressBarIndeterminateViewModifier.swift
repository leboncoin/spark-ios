//
//  ProgressBarIndeterminateViewModifier.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

private struct ProgressBarIndeterminateViewModifier: ViewModifier {

    // MARK: - Properties

    let isAnimated: Bool

    @Environment(\.theme) private var theme

    @State private var type: ProgressBarIndeterminateAnimationType?
    @State private var data = ProgressBarIndeterminateAnimatedData()
    @State private var width: CGFloat = .zero

    // MARK: - View

    func body(content: Content) -> some View {
        GeometryReader { geometryReader in
            content
                .frame(width: self.data.indicatorWidth)
                .offset(x: self.data.leadingSpaceWidth)
                .opacity(self.theme.opacity.indeterminateIndicator(isAnimated: self.isAnimated))
                .onAppear {
                    self.width = geometryReader.size.width
                }
                .onChange(of: geometryReader.size) {
                    self.width = geometryReader.size.width
                }
        }
        .onChange(of: self.width) {
            self.updateData()
        }
        .onChange(of: self.type) {
            withAnimation(self.type?.animation(duration: self.theme.animation.duration)) {
                self.updateData()
            }
        }
        .task(id: self.isAnimated) {
            self.type = .init(isAnimated: self.isAnimated)
            guard self.isAnimated else { return }

            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(self.theme.animation.duration))
                guard !Task.isCancelled else { return }

                self.type = self.type?.nextType
            }
        }
    }

    // MARK: - Setter

    private func updateData() {
        self.data = .init(
            type: self.type,
            trackWidth: self.width,
            indicatorMaxWidthRatio: self.theme.size.indeterminateIndicatorMaxWidthRatio
        )
    }
}

extension View {

    func progressBarIndeterminateIndicator(isAnimated: Bool) -> some View {
        self.modifier(ProgressBarIndeterminateViewModifier(isAnimated: isAnimated))
    }
}
