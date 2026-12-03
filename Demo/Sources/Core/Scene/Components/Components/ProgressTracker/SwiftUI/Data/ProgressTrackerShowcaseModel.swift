//
//  ProgressTrackerShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The values used to display a progress tracker in the documentation page.
@Observable
final class ProgressTrackerShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var intent: ProgressTrackerIntent = .main
    var variant: ProgressTrackerVariant = .tinted
    var size: ProgressTrackerSize = .medium
    var orientation: ProgressTrackerOrientation = .horizontal
    var interactionState: ProgressTrackerInteractionState = .none
    var contentType: ProgressTrackerContentType = .page
    var showLabel: Bool = true
    var numberOfPages: Int = 3
    var currentPageIndex: Int = 1
    var disabledPageIndex: Int?
    var useFullWidth: Bool = false
    var completedIndicatorIcon: Iconography?
    var currentPageIndicatorIcon: Iconography?

    // MARK: - Initialization

    required init() {
        super.init()
        self.isEnabled.showInShowcase = true
    }

    convenience init(
        orientation: ProgressTrackerOrientation = .horizontal,
        currentPageIndex: Int = 1
    ) {
        self.init()
        self.orientation = orientation
        self.currentPageIndex = currentPageIndex
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? ProgressTrackerShowcaseModel else {
            return
        }

        self.intent = model.intent
        self.variant = model.variant
        self.size = model.size
        self.orientation = model.orientation
        self.interactionState = model.interactionState
        self.contentType = model.contentType
        self.showLabel = model.showLabel
        self.numberOfPages = model.numberOfPages
        self.currentPageIndex = model.currentPageIndex
        self.disabledPageIndex = model.disabledPageIndex
        self.useFullWidth = model.useFullWidth
        self.completedIndicatorIcon = model.completedIndicatorIcon
        self.currentPageIndicatorIcon = model.currentPageIndicatorIcon
    }

    // MARK: - Getter

    /// The labels of the pages.
    var labels: [String] {
        (0..<self.numberOfPages).map { "Page \($0 + 1)" }
    }

    /// The indicator text of a page (used by the *text* content type).
    static func indicatorText(_ index: Int) -> String {
        "A\(index + 1)"
    }

    /// The indicator icon of the pages (used by the *icon* content type).
    static let indicatorIcon: Iconography = .check
}
