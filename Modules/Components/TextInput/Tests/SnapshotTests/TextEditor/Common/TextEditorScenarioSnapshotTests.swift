//
//  TextEditorScenarioSnapshotTests.swift
//  SparkTextEditorSnapshotTests
//
//  Created by robin.lemaire on 30/11/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

@testable import SparkComponentTextInput
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonTesting
import UIKit
import SwiftUI

enum TextEditorScenarioSnapshotTests: String, CaseIterable {
    case testStatesAndTextLengths
    case testA11ySizesAndHeights
    case testDarkMode
    case testHeightsAndContentResilience
    case testStatesAndPlaceholderLengths
    case testFocusIntents
//        case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool) throws -> [TextEditorConfigurationSnapshotTests] {
        switch self {
        case .testStatesAndTextLengths:
            return self.testStatesAndTextLengths(isSwiftUIComponent: isSwiftUIComponent)
        case .testA11ySizesAndHeights:
            return self.testA11ySizesAndHeights()
        case .testDarkMode:
            return self.testDarkMode(isSwiftUIComponent: isSwiftUIComponent)
        case .testHeightsAndContentResilience:
            return self.testHeightsAndContentResilience(isSwiftUIComponent: isSwiftUIComponent)
        case .testStatesAndPlaceholderLengths:
            return self.testStatesAndPlaceholderLengths(isSwiftUIComponent: isSwiftUIComponent)
        case .testFocusIntents:
            return self.testFocusIntents()
//        case .documentation:
//            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// States And Text Lengths
    ///
    /// Description: To test all states with all lenght of text
    private func testStatesAndTextLengths(isSwiftUIComponent: Bool) -> [TextEditorConfigurationSnapshotTests] {
        let states = TextInputState.allCases
        let contentResiliences = TextInputContentResilience.allCases(isSwiftUIComponent: isSwiftUIComponent)

        return states.flatMap { state in
            contentResiliences.map { contentResilience in
                return .init(
                    scenario: self,
                    intent: .neutral,
                    state: state,
                    content: contentResilience,
                    placeholder: .empty,
                    height: .flexible,
                    isFocused: false
                )
            }
        }
    }

    /// A11y sizes And Heights
    ///
    /// Description: To test all a11y sizes for different height
    private func testA11ySizesAndHeights() -> [TextEditorConfigurationSnapshotTests] {
        let heights = TextEditorHeight.allCases

        return heights.map { height -> TextEditorConfigurationSnapshotTests in
                .init(
                    scenario: self,
                    intent: .neutral,
                    state: .enabled,
                    content: .smallText,
                    placeholder: .empty,
                    height: height,
                    isFocused: false,
                    sizes: Constants.Sizes.all
                )
        }
    }

    /// Dark Mode
    ///
    /// Description: To test dark mode for all states
    private func testDarkMode(isSwiftUIComponent: Bool) -> [TextEditorConfigurationSnapshotTests] {
        let states = TextInputState.allCases

        return states.map { state -> TextEditorConfigurationSnapshotTests in
                .init(
                    scenario: self,
                    intent: .neutral,
                    state: state,
                    content: .smallText,
                    placeholder: .empty,
                    height: .flexible,
                    isFocused: false,
                    modes: [.dark]
                )
        }
    }

    /// Heights And Content Resilience
    ///
    /// Description: To test different height for different content resilience
    private func testHeightsAndContentResilience(isSwiftUIComponent: Bool) -> [TextEditorConfigurationSnapshotTests] {
        let contentResiliences = TextInputContentResilience.allCases(isSwiftUIComponent: isSwiftUIComponent)
        let heights = TextEditorHeight.allCases

        return contentResiliences.flatMap { contentResilience in
            heights.map { height in
                return .init(
                    scenario: self,
                    intent: .neutral,
                    state: .enabled,
                    content: contentResilience,
                    placeholder: .empty,
                    height: height,
                    isFocused: false
                )
            }
        }
    }

    /// States And Placeholder Lengths
    ///
    /// Description: To test all states with all lenght of placeholder
    private func testStatesAndPlaceholderLengths(isSwiftUIComponent: Bool) -> [TextEditorConfigurationSnapshotTests] {
        let states = TextInputState.allCases
        let placeholders = TextInputPlaceholder.allCases(isSwiftUIComponent: isSwiftUIComponent)

        return states.flatMap { state in
            placeholders.map { placeholder in
                return .init(
                    scenario: self,
                    intent: .neutral,
                    state: state,
                    content: .empty,
                    placeholder: placeholder,
                    height: .flexible,
                    isFocused: false
                )
            }
        }
    }

    /// Focus Intents
    ///
    /// Description: To test all intents with focus state
    private func testFocusIntents() -> [TextEditorConfigurationSnapshotTests] {
        let intents = TextEditorIntent.allCases

        return intents.map { intent in
            return .init(
                scenario: self,
                intent: intent,
                state: .enabled,
                content: .smallText,
                placeholder: .empty,
                height: .flexible,
                isFocused: true
            )
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [TextEditorConfigurationSnapshotTests] {
        let content = [TextInputContentResilience.smallText, .multilineText]

        return content.map { content in
            return .init(
                scenario: self,
                intent: .neutral,
                state: .enabled,
                content: content,
                placeholder: .empty,
                height: .flexible,
                isFocused: true,
                modes: Constants.Modes.all
            )
        }
    }
}
