//
//  ProgressTrackerViewModelDeprecated.swift
//  SparkComponentProgressTracker
//
//  Created by Michael Zimmermann on 24.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation
import SwiftUI
import SparkTheming

/// A view model for a Progress Tracker.
final class ProgressTrackerViewModelDeprecated<ComponentContent: ProgressTrackerContentIndicatingDeprecated>: ObservableObject where ComponentContent: Equatable {

    var theme: any Theme {
        didSet {
            self.themeDidUpdate()
        }
    }

    var showDefaultPageNumber: Bool {
        get {
            return self.content.showDefaultPageNumber
        }
        set {
            guard self.content.showDefaultPageNumber != newValue else { return }
            self.content.showDefaultPageNumber = newValue
        }
    }

    private(set) var isEnabled: Bool = true {
        didSet {
            guard self.isEnabled != oldValue else { return }
            self.updateEnabledIndices()
        }
    }

    var numberOfPages: Int {
        set {
            self.content.numberOfPages = newValue
        }
        get {
            return self.content.numberOfPages
        }
    }

    var currentPageIndex: Int {
        set {
            self.content.currentPageIndex = min(max(0, newValue), self.content.numberOfPages - 1)
        }
        get {
            return self.content.currentPageIndex
        }
    }

    // MARK: Published properties
    @Published var orientation: ProgressTrackerOrientation {
        didSet {
            guard self.orientation != oldValue else { return }
            self.updateSpacings()
        }
    }

    @Published var useFullWidth = false
    @Published var content: ProgressTrackerContentDeprecated<ComponentContent>
    @Published var disabledIndices = Set<Int>()

    @Published var spacings: ProgressTrackerSpacingDeprecated
    @Published var font: any TypographyFontToken
    @Published var labelColor: any ColorToken
    @Published var interactionState: ProgressTrackerInteractionState = .none

    @Published var currentPressedIndicator: Int?

    // MARK: Private properties
    private var spacingUseCase: any ProgressTrackerGetSpacingsUseCaseableDeprecated

    // MARK: - Initialization
    init(theme: any Theme,
         orientation: ProgressTrackerOrientation,
         content: ProgressTrackerContentDeprecated<ComponentContent>,
         spacingUseCase: any ProgressTrackerGetSpacingsUseCaseableDeprecated = ProgressTrackerGetSpacingsUseCaseDeprecated()
    ) {
        self.orientation = orientation
        self.theme = theme
        self.content = content
        self.spacingUseCase = spacingUseCase

        self.spacings = spacingUseCase.execute(spacing: theme.layout.spacing, orientation: orientation)

        self.font = theme.typography.body2Highlight
        self.labelColor = theme.colors.base.onSurface
    }

    private func themeDidUpdate() {
        self.updateSpacings()
        self.updateFont()
        self.updateLabelColor()
    }

    private func updateSpacings() {
        self.spacings = spacingUseCase.execute(spacing: self.theme.layout.spacing, orientation: self.orientation)
    }

    private func updateFont() {
        self.font = self.theme.typography.body2Highlight
    }

    private func updateLabelColor() {
        self.labelColor = self.theme.colors.base.onSurface
    }

    func labelOpacity(forIndex index: Int) -> CGFloat {
        return self.labelOpacity(isDisabled: self.disabledIndices.contains(index))
    }

    func labelOpacity(isDisabled: Bool) -> CGFloat {
        return isDisabled ? self.theme.dims.dim1 : 1.0
    }

    @discardableResult
    func setIsEnabled(_ isEnabled: Bool) -> Self {
        self.isEnabled = isEnabled
        return self
    }

    func setIsEnabled(isEnabled: Bool, forIndex index: Int) {
        if isEnabled {
            self.disabledIndices.remove(index)
        } else {
            self.disabledIndices.insert(index)
        }
    }

    func isEnabled(at index: Int) -> Bool {
        return !self.disabledIndices.contains(index)
    }

    func isSelected(at index: Int) -> Bool {
        return self.content.currentPageIndex == index
    }

    func isHighlighted(at index: Int) -> Bool {
        return self.currentPressedIndicator == index
    }

    private func updateEnabledIndices() {
        if !self.isEnabled {
            for i in (0..<self.numberOfPages) {
                self.disabledIndices.insert(i)
            }
        } else {
            self.disabledIndices.removeAll()
        }
    }
}
