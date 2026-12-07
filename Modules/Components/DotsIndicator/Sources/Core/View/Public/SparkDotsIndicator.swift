//
//  SparkDotsIndicator.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

/// The Dots Indicator shows the user's progress in a sequence of pages (carousel, onboarding, ...).
///
/// The **active dot** (the current page) is wider than the **inactive dots**.
/// By default, the dots indicator is not interactive and the first page is selected.
///
/// ## Example of usage
///
/// ### Default (not interactive)
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///
///     var body: some View {
///         SparkDotsIndicator(numberOfPages: 5, currentPage: 2)
///             .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### With size and intent
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///
///     var body: some View {
///         SparkDotsIndicator(numberOfPages: 5, currentPage: 2)
///             .sparkTheme(self.theme)
///             .sparkDotsIndicatorSize(.small)
///             .sparkDotsIndicatorIntent(.surface)
///     }
/// }
/// ```
///
/// ### With interaction
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var currentPage: Int = 0
///
///     var body: some View {
///         SparkDotsIndicator(numberOfPages: 5, currentPage: self.$currentPage)
///             .sparkTheme(self.theme)
///             .sparkDotsIndicatorSize(.large)
///     }
/// }
/// ```
///
/// ### Follows the swipe
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var position: CGFloat = 0
///
///     var body: some View {
///         // position: the page index plus the fraction of the swipe toward the next page (2.53 for example).
///         SparkDotsIndicator(numberOfPages: 5, position: self.position)
///             .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### Automatic
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var currentPage: Int = 0
///     @State private var isPaused: Bool = false
///
///     var body: some View {
///         SparkDotsIndicator(
///             numberOfPages: 5,
///             currentPage: self.$currentPage,
///             interval: .seconds(3),
///             isPaused: self.isPaused,
///             loop: .restart
///         )
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **size** : ``sparkDotsIndicatorSize(_:)`` (View extension)
/// - **intent** : ``sparkDotsIndicatorIntent(_:)`` (View extension)
///
/// > If theses values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Interaction
///
/// The *Binding* initializer makes the dots indicator interactive:
/// - **Tap**: tapping before the active dot shows the previous page, tapping after it shows the next page.
/// - **Swipe**: swiping to the leading edge shows the next page, swiping to the trailing edge shows the previous page.
/// - **Long press and move**: after a long press, moving the finger changes the page dot after dot.
///
/// Each page change triggers a selection haptic feedback.
///
/// ## Automatic
///
/// The *interval* initializer sets the next page on the *currentPage* binding after each interval.
/// The ``DotsIndicatorLoop`` sets the page requested after the last page (**stop** by default).
///
/// The timer restarts on every change of the current page, so a manual change gives a full interval on the new page.
/// The timer runs only when the indicator is not paused, is enabled, VoiceOver is off and the scene is active.
///
/// > With a *TabView*, pause the indicator while the user drags the pages.
///
/// > **WCAG 2.2.2 (Pause, Stop, Hide)**: always display a visible control which lets the user pause and resume the automatic change, and pass its state to *isPaused*.
///
/// ## Accessibility
///
/// The dots indicator is a single accessibility element, with a value like **"Page 1 of 5"**.
/// When it is interactive (*Binding* initializer), VoiceOver users can swipe up/down to change the page.
/// You should set an **accessibilityLabel** to give context to screen readers.
///
/// ## Rendering
///
/// ### Sizes
///
/// | Small | Medium (default) | Large |
/// |:---:|:---:|:---:|
/// | ![Small size.](dotsIndicator_size_small.png) | ![Medium size.](dotsIndicator_size_medium.png) | ![Large size.](dotsIndicator_size_large.png) |
///
/// ### Intents
///
/// | Support (default) | Surface |
/// |:---:|:---:|
/// | ![Support intent.](dotsIndicator_intent_support.png) | ![Surface intent.](dotsIndicator_intent_surface.png) |
///
/// ### Follows the swipe
///
/// | Position 2.5 |
/// |:---:|
/// | ![Position 2.5.](dotsIndicator_position.png) |
///
/// ### States
///
/// | Enabled | Disabled |
/// |:---:|:---:|
/// | ![Enabled state.](dotsIndicator_size_medium.png) | ![Disabled state.](dotsIndicator_isDisabled.png) |
///
public struct SparkDotsIndicator: View {

    // MARK: - Properties

    @Binding private var currentPage: Int
    private let numberOfPages: Int
    private let isInteractive: Bool
    private let position: CGFloat?
    private let interval: Duration?
    private let isPaused: Bool
    private let loop: DotsIndicatorLoop

    @Environment(\.theme) private var theme

    private var selectedPage: Int {
        self.currentPage.clampedPage(numberOfPages: self.numberOfPages)
    }

    /// The animation of the active dot. No animation when the position is set: the dots follow it.
    private var activeDotAnimation: Animation? {
        self.position == nil ? self.theme.animation.activeDot : nil
    }

    // MARK: - Initialization

    /// Create a non interactive dots indicator.
    ///
    /// - Parameters:
    ///   - numberOfPages: The number of pages (dots).
    ///   - currentPage: The index of the current page, starting at **0**.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///
    ///     var body: some View {
    ///         SparkDotsIndicator(numberOfPages: 5, currentPage: 0)
    ///             .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    public init(numberOfPages: Int, currentPage: Int) {
        self.init(
            numberOfPages: numberOfPages,
            currentPage: .constant(currentPage),
            isInteractive: false
        )
    }

    /// Create a non interactive dots indicator which follows the swipe.
    ///
    /// The active dot narrows and the next dot widens with the *position*, without animation.
    ///
    /// - Parameters:
    ///   - numberOfPages: The number of pages (dots).
    ///   - position: The page index plus the fraction of the swipe toward the next page (**2.53** for example).
    ///   The position is wrapped between **0** and *numberOfPages*: a swipe from the last page widens the first dot.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var position: CGFloat = 0
    ///
    ///     var body: some View {
    ///         SparkDotsIndicator(numberOfPages: 5, position: self.position)
    ///             .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    public init(numberOfPages: Int, position: CGFloat) {
        self.init(
            numberOfPages: numberOfPages,
            currentPage: .constant(position.dotsIndicatorPage(numberOfPages: numberOfPages)),
            isInteractive: false,
            position: position
        )
    }

    /// Create an interactive dots indicator.
    ///
    /// - Parameters:
    ///   - numberOfPages: The number of pages (dots).
    ///   - currentPage: The binding index of the current page, starting at **0**.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var currentPage: Int = 0
    ///
    ///     var body: some View {
    ///         SparkDotsIndicator(numberOfPages: 5, currentPage: self.$currentPage)
    ///             .sparkTheme(self.theme)
    ///             .sparkDotsIndicatorSize(.large)
    ///     }
    /// }
    /// ```
    public init(numberOfPages: Int, currentPage: Binding<Int>) {
        self.init(
            numberOfPages: numberOfPages,
            currentPage: currentPage,
            isInteractive: true
        )
    }

    /// Create an interactive and automatic dots indicator.
    ///
    /// After each *interval*, the indicator sets the next page on the *currentPage* binding.
    /// The timer restarts on every change of the current page.
    ///
    /// - Parameters:
    ///   - numberOfPages: The number of pages (dots).
    ///   - currentPage: The binding index of the current page, starting at **0**.
    ///   - interval: The time each page stays selected before the next page is set. Must be positive, otherwise the timer doesn't run.
    ///   - isPaused: Pause the timer. Set it from a visible pause control and while the user drags the pages. Default is **false**.
    ///   - loop: The page requested after the last page. Default is ``DotsIndicatorLoop/default``.
    ///   - position: The page index plus the fraction of the swipe toward the next page.
    ///   When it is set, the dots follow it (without animation) and the *currentPage* only drives the timer. Default is **nil**.
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var currentPage: Int = 0
    ///     @State private var isPaused: Bool = false
    ///
    ///     var body: some View {
    ///         VStack {
    ///             SparkDotsIndicator(
    ///                 numberOfPages: 5,
    ///                 currentPage: self.$currentPage,
    ///                 interval: .seconds(3),
    ///                 isPaused: self.isPaused,
    ///                 loop: .restart
    ///             )
    ///             .sparkTheme(self.theme)
    ///
    ///             Button(self.isPaused ? "Play" : "Pause") {
    ///                 self.isPaused.toggle()
    ///             }
    ///         }
    ///     }
    /// }
    /// ```
    public init(
        numberOfPages: Int,
        currentPage: Binding<Int>,
        interval: Duration,
        isPaused: Bool = false,
        loop: DotsIndicatorLoop = .default,
        position: CGFloat? = nil
    ) {
        self.init(
            numberOfPages: numberOfPages,
            currentPage: currentPage,
            isInteractive: true,
            position: position,
            interval: interval,
            isPaused: isPaused,
            loop: loop
        )
    }

    private init(
        numberOfPages: Int,
        currentPage: Binding<Int>,
        isInteractive: Bool,
        position: CGFloat? = nil,
        interval: Duration? = nil,
        isPaused: Bool = false,
        loop: DotsIndicatorLoop = .default
    ) {
        self._currentPage = currentPage
        self.numberOfPages = numberOfPages
        self.isInteractive = isInteractive
        self.position = position
        self.interval = interval
        self.isPaused = isPaused
        self.loop = loop
    }

    // MARK: - View

    public var body: some View {
        ForEach(0..<Swift.max(self.numberOfPages, 0), id: \.self) { index in
            DotsIndicatorDot(progress: self.progress(index: index))
                .dotsIndicatorDotFrame(index: index, selectedPage: self.selectedPage, numberOfPages: self.numberOfPages)
        }
        .dotsIndicatorLayout()
        .optionalAnimation(self.activeDotAnimation, value: self.selectedPage)
        .dotsIndicatorOpacity()
        .dotsIndicatorTapInteraction(
            isInteractive: self.isInteractive,
            numberOfPages: self.numberOfPages,
            currentPage: self.$currentPage
        )
        .dotsIndicatorAuto(
            interval: self.interval,
            isPaused: self.isPaused,
            loop: self.loop,
            numberOfPages: self.numberOfPages,
            currentPage: self.$currentPage
        )
        .dotsIndicatorAccessibility(
            isInteractive: self.isInteractive,
            numberOfPages: self.numberOfPages,
            currentPage: self.$currentPage
        )
    }

    // MARK: - Getter

    /// The progress of the dot toward the active state, from the position if it is set, otherwise from the selected page.
    private func progress(index: Int) -> CGFloat {
        if let position = self.position {
            return position.dotsIndicatorProgress(index: index, numberOfPages: self.numberOfPages)
        }

        return index == self.selectedPage ? 1 : 0
    }
}
