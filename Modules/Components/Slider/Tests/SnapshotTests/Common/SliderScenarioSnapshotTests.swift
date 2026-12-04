//
//  SliderScenarioSnapshotTests.swift
//  SparkComponentSliderSnapshotTests
//
//  Created by robin.lemaire on 27/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentSlider
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum SliderScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testContentsAndStep
    case testFloatingValue
    case testA11ySizes
    case testModes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool = false) -> [SliderConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testContentsAndStep:
            return self.testContentsAndStep()
        case .testFloatingValue:
            return self.testFloatingValue(isSwiftUIComponent: isSwiftUIComponent)
        case .testA11ySizes:
            return self.testA11ySizes()
        case .testModes:
            return self.testModes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [SliderConfigurationSnapshotTests] {
        let intents = SliderIntent.allCases

        return intents.map { intent in
            .init(
                scenario: self,
                intent: intent,
                content: .allValues,
                modes: Constants.Modes.all
            )
        }
    }

    /// Contents And Step
    ///
    /// Description: To test all contents and step
    private func testContentsAndStep() -> [SliderConfigurationSnapshotTests] {
        let contentTypes = SliderContentType.allCases
        let contents = SliderContent.allCases
        let steps = Bool.allCases

        return contents.flatMap { content in
            contentTypes.flatMap { contentType in
                steps.map { step in
                        .init(
                            scenario: self,
                            content: content,
                            contentType: contentType,
                            step: step
                        )
                }
            }
        }
    }

    /// Floating Value
    ///
    /// Description: To test isFloatingValue
    private func testFloatingValue(isSwiftUIComponent: Bool) -> [SliderConfigurationSnapshotTests] {
        guard !isSwiftUIComponent else {
            return []
        }

        let contentTypes = SliderContentType.allCases

        return contentTypes.map { contentType in
                .init(
                    scenario: self,
                    content: .allValues,
                    contentType: contentType,
                    isFloatingValue: true
                )
        }
    }

    /// A11y sizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [SliderConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .allValues,
                contentType: .text,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// Modes
    ///
    /// Description: To test modes
    private func testModes() -> [SliderConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                content: .allValues,
                contentType: .text,
                modes: Constants.Modes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [SliderConfigurationSnapshotTests] {
        var items: [SliderConfigurationSnapshotTests] = []

        // Default
        items.append(.init(
            scenario: self,
            documentationName: "default"
        ))

        // All contents with documentationName
        let contents = SliderContent.allCases.filter { $0.documentationName != nil }
        items.append(contentsOf: contents.map { content in
            SliderConfigurationSnapshotTests(
                scenario: self,
                content: content,
                documentationName: content.documentationName
            )
        })

        return items
    }
}
