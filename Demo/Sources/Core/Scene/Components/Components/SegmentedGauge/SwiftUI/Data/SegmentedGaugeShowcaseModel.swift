//
//  SegmentedGaugeShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedGauge

/// The values used to display a segmented gauge in the documentation page.
@Observable
final class SegmentedGaugeShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var type: SegmentedGaugeDemoType = .medium
    var customLevel: Int = 3
    var customColorToken: ColorTokens = .main
    var customOpacity: Int = 50
    var segments: SegmentedGaugeSegments = .default
    var size: SegmentedGaugeSize = .default
    var alignment: SegmentedGaugeAlignment = .default
    var withMarker: Bool = true
    var isTitle: Bool = true
    var title: String = "My Segmented Gauge"
    var isCustomTitle: Bool = false
    var descriptionText: String = "Description"
    var isCustomDescription: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        type: SegmentedGaugeDemoType = .medium,
        isTitle: Bool = true
    ) {
        self.init()
        self.type = type
        self.isTitle = isTitle
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? SegmentedGaugeShowcaseModel else {
            return
        }

        self.type = model.type
        self.customLevel = model.customLevel
        self.customColorToken = model.customColorToken
        self.customOpacity = model.customOpacity
        self.segments = model.segments
        self.size = model.size
        self.alignment = model.alignment
        self.withMarker = model.withMarker
        self.isTitle = model.isTitle
        self.title = model.title
        self.isCustomTitle = model.isCustomTitle
        self.descriptionText = model.descriptionText
        self.isCustomDescription = model.isCustomDescription
    }

    // MARK: - Getter

    /// The real type of the component, built from the demo type and the custom values.
    var realType: SegmentedGaugeType {
        return switch self.type {
        case .veryHigh: .veryHigh
        case .high: .high
        case .medium: .medium
        case .low: .low
        case .veryLow: .veryLow
        case .noData: .noData
        case .custom: .custom(
            level: self.customLevel,
            colorToken: self.customColorToken.value,
            dim: CGFloat(self.customOpacity) / 100
        )
        }
    }
}
