//
//  DotsIndicatorAutoViewModifier.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The automatic mode of the dots indicator: after each *interval*, the next page is set on the *currentPage*.
///
/// The timer restarts on every change of the current page (a manual change gives a full interval on the new page),
/// of the interval, the pause, the loop, the enabled state, the VoiceOver state and the scene phase.
///
/// The timer runs only when:
/// - the interval is positive,
/// - the indicator is not paused,
/// - the view is enabled,
/// - VoiceOver is off,
/// - the scene is active.
private struct DotsIndicatorAutoViewModifier: ViewModifier {

    // MARK: - Type

    /// The values which restart the timer when they change.
    private struct TimerID: Hashable {
        let page: Int
        let numberOfPages: Int
        let interval: Duration
        let loop: DotsIndicatorLoop
        let isRunning: Bool
    }

    // MARK: - Properties

    let interval: Duration?
    let isPaused: Bool
    let loop: DotsIndicatorLoop
    let numberOfPages: Int
    @Binding var currentPage: Int

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.accessibilityVoiceOverEnabled) private var isVoiceOverEnabled
    @Environment(\.scenePhase) private var scenePhase

    /// The current direction (only used by the **reverse** loop).
    @State private var isForward = true

    // MARK: - Private Properties

    private var selectedPage: Int {
        self.currentPage.clampedPage(numberOfPages: self.numberOfPages)
    }

    private var isRunning: Bool {
        guard let interval = self.interval else { return false }
        return interval > .zero
        && !self.isPaused
        && self.isEnabled
        && !self.isVoiceOverEnabled
        && self.scenePhase == .active
    }

    // MARK: - View

    @ViewBuilder
    func body(content: Content) -> some View {
        if let interval = self.interval {
            content.task(id: TimerID(
                page: self.selectedPage,
                numberOfPages: self.numberOfPages,
                interval: interval,
                loop: self.loop,
                isRunning: self.isRunning
            )) { @MainActor in
                guard self.isRunning else { return }
                await self.runTimer(interval: interval)
            }
        } else {
            content
        }
    }

    // MARK: - Methods

    @MainActor
    private func runTimer(interval: Duration) async {
        try? await Task.sleep(for: interval)
        guard !Task.isCancelled,
              let step = self.selectedPage.dotsIndicatorAutoStep(
                numberOfPages: self.numberOfPages,
                loop: self.loop,
                isForward: self.isForward
              ) else {
            return
        }

        self.isForward = step.isForward
        self.currentPage = step.page
    }
}

extension View {

    /// Add the automatic mode on the dots indicator (nothing when the *interval* is nil).
    func dotsIndicatorAuto(
        interval: Duration?,
        isPaused: Bool,
        loop: DotsIndicatorLoop,
        numberOfPages: Int,
        currentPage: Binding<Int>
    ) -> some View {
        self.modifier(DotsIndicatorAutoViewModifier(
            interval: interval,
            isPaused: isPaused,
            loop: loop,
            numberOfPages: numberOfPages,
            currentPage: currentPage
        ))
    }
}
