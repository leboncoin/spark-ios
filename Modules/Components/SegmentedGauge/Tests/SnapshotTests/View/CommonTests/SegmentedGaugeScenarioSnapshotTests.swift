//
//  SegmentedGaugeScenarioSnapshotTests.swift
//  SparkComponentSegmentedGaugeSnapshotTests
//
//  Created by robin.lemaire on 29/30/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

@testable import SparkComponentSegmentedGauge
@_spi(SI_SPI) import SparkComponentSegmentedGaugeTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum SegmentedGaugeScenarioSnapshotTests: String, CaseIterable {
    case testAlignments
    case testSegmentsAndMarker
    case testSizes
    case testTypesAndModes
    case testContents

    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [SegmentedGaugeConfigurationSnapshotTests] {
        switch self {
        case .testAlignments:
            return self.testAlignments()
        case .testSegmentsAndMarker:
            return self.testSegmentsAndMarker()
        case .testSizes:
            return self.testSizes()
        case .testTypesAndModes:
            return self.testTypesAndModes()
        case .testContents:
            return self.testContents()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Alignments
    ///
    /// Description: Test all alignments
    private func testAlignments() -> [SegmentedGaugeConfigurationSnapshotTests] {
        let alignments = SegmentedGaugeAlignment.allCases

        return alignments.map { alignment in
                .init(
                    scenario: self,
                    alignment: alignment,
                    sizes: Constants.Sizes.all
                )
        }
    }

    /// Segments And Marker
    ///
    /// Description: Test all segments and all withMarker
    private func testSegmentsAndMarker() -> [SegmentedGaugeConfigurationSnapshotTests] {
        let segments = SegmentedGaugeSegments.allCases
        let withMarkers = Bool.allCases

        return segments.flatMap { segments in
            withMarkers.map { withMarker in
                    .init(
                        scenario: self,
                        withMarker: withMarker,
                        segments: segments
                    )
            }
        }
    }

    /// Sizes
    ///
    /// Description: Test all sizes
    private func testSizes() -> [SegmentedGaugeConfigurationSnapshotTests] {
        let sizes = SegmentedGaugeSize.allCases

        return sizes.map { size in
                .init(
                    scenario: self,
                    size: size,
                    sizes: Constants.Sizes.all
                )
        }
    }

    /// Types And Modes
    ///
    /// Description: Test all type and withMarker and all modes
    private func testTypesAndModes() -> [SegmentedGaugeConfigurationSnapshotTests] {
        let types = SegmentedGaugeTestingType.allCases

        return types.map { type in
                .init(
                    scenario: self,
                    withMarker: true,
                    type: type,
                    modes: Constants.Modes.all
                )
        }
    }

    /// Contents
    ///
    /// Description: Test all segments and all withMarker
    private func testContents() -> [SegmentedGaugeConfigurationSnapshotTests] {
        let titles = SegmentedGaugeTitle.allCases
        let descriptions = SegmentedGaugeDescription.allCases

        return titles.flatMap { title in
            descriptions.map { description in
                    .init(
                        scenario: self,
                        title: title,
                        description: description
                    )
            }
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [SegmentedGaugeConfigurationSnapshotTests] {
        var items: [SegmentedGaugeConfigurationSnapshotTests] = []

        // All content
        items.append(.init(
            scenario: self,
            withMarker: false,
            title: .text,
            description: .text,
            documentationName: "all"
        ))

        // All label content
        items.append(.init(
            scenario: self,
            withMarker: false,
            title: .other,
            description: .other,
            documentationName: "all_label"
        ))

        // Description only
        items.append(.init(
            scenario: self,
            withMarker: false,
            title: .withoutText,
            description: .text,
            documentationName: "description"
        ))

        // Description label only
        items.append(.init(
            scenario: self,
            withMarker: false,
            title: .withoutText,
            description: .other,
            documentationName: "description_label"
        ))

        // Segments
        for segments in SegmentedGaugeSegments.allCases {
            items.append(.init(
                scenario: self,
                withMarker: false,
                segments: segments,
                documentationName: "segments_\(segments)"
            ))
        }

        // Size
        for size in SegmentedGaugeSize.allCases {
            items.append(.init(
                scenario: self,
                size: size,
                documentationName: "size_\(size)"
            ))
        }

        // Marker
        items.append(.init(
            scenario: self,
            withMarker: true,
            documentationName: "marker"
        ))

        return items
    }
}
