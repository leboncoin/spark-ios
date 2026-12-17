//
//  ProgressTrackerScenarioSnapshotTests.swift
//  SparkComponentProgressTrackerSnapshotTests
//
//  Created by Michael Zimmermann on 12.02.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation
import SwiftUI
import UIKit
@testable import SparkComponentProgressTracker
@_spi(SI_SPI) import SparkCommonSnapshotTesting

enum ProgressTrackerContentType {
    case icon
    case text
    case empty
}

enum ProgressTrackerScenarioSnapshotTests: String, CaseIterable {
    case testIntents // All intents
    case testVariantsAndStates // All variants and states
    case testContentResilience // Test content resilience
    case testSizes // Test component sizes
    case testA11ySizes // Test all a11y sizes
    case testOrientationsAndLabels // Test orientation with different label sizes

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents(isSwiftUIComponent: isSwiftUIComponent)
        case .testVariantsAndStates:
            return self.testVariantsAndStates(isSwiftUIComponent: isSwiftUIComponent)
        case .testContentResilience:
            return self.testContentResilience(isSwiftUIComponent: isSwiftUIComponent)
        case .testSizes:
            return self.testSizes(isSwiftUIComponent: isSwiftUIComponent)
        case .testA11ySizes:
            return self.testA11ySizes(isSwiftUIComponent: isSwiftUIComponent)
        case .testOrientationsAndLabels:
            return self.testOrientationsAndLabels(isSwiftUIComponent: isSwiftUIComponent)
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {
        let intents = ProgressTrackerIntent.allCases

        return intents.map {
            .init(
                scenario: self,
                intent: $0,
                variant: .outlined,
                state: .normal,
                contentType: .icon,
                size: .medium,
                orientation: .horizontal,
                labels: [],
                modes: Constants.Modes.all,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// VariantsAndStates
    ///
    /// Description: To test all variants & states
    private func testVariantsAndStates(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {
        let variants = ProgressTrackerVariant.allCases
        let states: [ProgressTrackerStateDeprecated] = [.normal, .pressed, .disabled]

        let allCases: [(variant: ProgressTrackerVariant, state: ProgressTrackerStateDeprecated)] = variants.flatMap{ variant in
            return states.map{ state in
                return (variant, state)
            }
        }

        return allCases.map {
            .init(
                scenario: self,
                intent: .support,
                variant: $0.variant,
                state: $0.state,
                contentType: .icon,
                size: .medium,
                orientation: .horizontal,
                labels: [],
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// ContentResilience
    ///
    /// Description: To test content resilience
    private func testContentResilience(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {

        let allContents: [ProgressTrackerContentType] = [.empty, .text]

        return allContents.map {
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: $0,
                size: .medium,
                orientation: .horizontal,
                labels: [],
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// Sizes
    ///
    /// Description: To test component sizes
    private func testSizes(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {

        return ProgressTrackerSize.allCases.map {
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: .text,
                size: $0,
                orientation: .horizontal,
                labels: [],
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// A11ySizes
    ///
    /// Description: To test all a11y sizes
    private func testA11ySizes(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {

        return [
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: .text,
                size: .medium,
                orientation: .horizontal,
                labels: [],
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// OrientationsAndLabels
    ///
    /// Description: test orientations with different labels sizes
    private func testOrientationsAndLabels(isSwiftUIComponent: Bool) -> [ProgressTrackerConfigurationSnapshotTests] {

        let longLabels = [
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
            "Lorem ipsum dolor sit amet",
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.",
            "Ut enim ad minim veniam",
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit"]

        return [
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: .text,
                size: .medium,
                orientation: .vertical,
                labels: [],
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            ),
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: .text,
                size: .medium,
                orientation: .horizontal,
                labels: longLabels,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default,
                frame: CGRect(x: 0, y: 0, width: 600, height: 300)
            ),
            .init(
                scenario: self,
                intent: .support,
                variant: .outlined,
                state: .normal,
                contentType: .text,
                size: .medium,
                orientation: .vertical,
                labels: longLabels,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default,
                frame: CGRect(x: 0, y: 0, width: 300, height: 300)
            )
        ]
    }
}
