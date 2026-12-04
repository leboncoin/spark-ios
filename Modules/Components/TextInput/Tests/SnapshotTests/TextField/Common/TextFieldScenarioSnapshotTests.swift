//
//  TextFieldScenarioSnapshotTests.swift
//  SparkTextFieldSnapshotTests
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

enum TextFieldScenarioSnapshotTests: String, CaseIterable {
    case testStatesAndTextLengths
    case testContentSides
    case testAddons
    case testFocusIntents
    case testSecureMode
    case testDarkMode
    case testA11ySizes
//    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool) throws -> [TextFieldConfigurationSnapshotTests] {
        switch self {
        case .testStatesAndTextLengths:
            return self.testStatesAndTextLengths(isSwiftUIComponent: isSwiftUIComponent)
        case .testContentSides:
            return self.testContentSides(isSwiftUIComponent: isSwiftUIComponent)
        case .testAddons:
            return self.testAddons(isSwiftUIComponent: isSwiftUIComponent)
        case .testFocusIntents:
            return self.testFocusIntents(isSwiftUIComponent: isSwiftUIComponent)
        case .testSecureMode:
            return self.testSecureMode()
        case .testDarkMode:
            return self.testDarkMode()
        case .testA11ySizes:
            return self.testA11ySizes()
//        case .documentation:
//            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// States And Text Lengths
    ///
    /// Description: To test all states with all lenght of text
    private func testStatesAndTextLengths(isSwiftUIComponent: Bool) -> [TextFieldConfigurationSnapshotTests] {
        let states = TextInputState.allCases
        let contentResiliences = TextInputContentResilience.allCases(isTextField: true)

        return states.flatMap { state in
            contentResiliences.map { contentResilience in

                return .init(
                    scenario: self,
                    intent: .neutral,
                    state: state,
                    content: contentResilience,
                    placeholder: .small,
                    leftContent: .button,
                    leftAddonContent: .image,
                    rightContent: .button,
                    rightAddonContent: .image,
                    isAddonsPadding: false,
                    isAddonsSeparator: false,
                    isClearButton: false,
                    isFocused: false,
                    isSecureEntry: false
                )
            }
        }
    }

    /// Content Sides
    ///
    /// Description: To test all content side
    private func testContentSides(isSwiftUIComponent: Bool) -> [TextFieldConfigurationSnapshotTests] {
        let contentStates = TextFieldSideViewState.allCases
        let isAddons = Bool.allCases
        let isClearButtons = isSwiftUIComponent ? Bool.allCases : [false]

        return contentStates.flatMap { contentState in
            isAddons.flatMap { isAddons in
                isClearButtons.map { isClearButton in

                    return .init(
                        scenario: self,
                        intent: .neutral,
                        state: .enabled,
                        content: .smallText,
                        placeholder: .small,
                        leftContent: contentState.isLeft ? .image : .empty,
                        leftAddonContent: isAddons ? .button : .empty,
                        rightContent: contentState.isRight ? .button : .empty,
                        rightAddonContent: isAddons ? .image : .empty,
                        isAddonsPadding: false,
                        isAddonsSeparator: false,
                        isClearButton: isClearButton,
                        isFocused: false,
                        isSecureEntry: false
                    )
                }
            }
        }
    }

    /// Addons
    ///
    /// Description: To test all addons
    private func testAddons(isSwiftUIComponent: Bool) -> [TextFieldConfigurationSnapshotTests] {
        let addonsContentStates = TextFieldSideViewState.allCases
        let isSideView = Bool.allCases
        let isAddonsPaddings = Bool.allCases
        let isAddonsSeparators = isSwiftUIComponent ? Bool.allCases : [false]

        return addonsContentStates.flatMap { addonsContentState in
            isSideView.flatMap { isSideView in
                isAddonsPaddings.flatMap { isAddonsPadding in
                    isAddonsSeparators.map { isAddonsSeparator in

                        return .init(
                            scenario: self,
                            intent: .neutral,
                            state: .enabled,
                            content: .smallText,
                            placeholder: .small,
                            leftContent: isSideView ? .image : .empty,
                            leftAddonContent: addonsContentState.isLeft ? .button : .empty,
                            rightContent: isSideView ? .button : .empty,
                            rightAddonContent: addonsContentState.isRight ? .image : .empty,
                            isAddonsPadding: isAddonsPadding,
                            isAddonsSeparator: isAddonsSeparator,
                            isClearButton: false,
                            isFocused: false,
                            isSecureEntry: false
                        )
                    }
                }
            }
        }
    }

    /// Focus Intents
    ///
    /// Description: To test focus for all intent
    private func testFocusIntents(isSwiftUIComponent: Bool) -> [TextFieldConfigurationSnapshotTests] {
        guard !isSwiftUIComponent else {
            return []
        }

        let intents = TextInputIntent.allCases

        return intents.flatMap { intent in
            [
                .init(
                    scenario: self,
                    intent: intent,
                    state: .enabled,
                    content: .smallText,
                    placeholder: .small,
                    leftContent: .button,
                    leftAddonContent: .image,
                    rightContent: .empty,
                    rightAddonContent: .image,
                    isAddonsPadding: false,
                    isAddonsSeparator: false,
                    isClearButton: true,
                    isFocused: true,
                    isSecureEntry: false,
                    modes: [.dark]
                )
            ]
        }
    }

    /// Secure Mode
    ///
    /// Description: To test secure mode
    private func testSecureMode() -> [TextFieldConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                intent: .neutral,
                state: .enabled,
                content: .smallText,
                placeholder: .small,
                leftContent: .empty,
                leftAddonContent: .empty,
                rightContent: .empty,
                rightAddonContent: .empty,
                isAddonsPadding: false,
                isAddonsSeparator: false,
                isClearButton: true,
                isFocused: false,
                isSecureEntry: true
            )
        ]
    }

    /// Dark Mode
    ///
    /// Description: To test dark mode for all states
    private func testDarkMode() -> [TextFieldConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                intent: .neutral,
                state: .enabled,
                content: .smallText,
                placeholder: .small,
                leftContent: .empty,
                leftAddonContent: .empty,
                rightContent: .empty,
                rightAddonContent: .empty,
                isAddonsPadding: false,
                isAddonsSeparator: false,
                isClearButton: true,
                isFocused: false,
                isSecureEntry: false,
                modes: [.dark]
            )
        ]
    }

    /// A11y sizes
    ///
    /// Description: To test all a11y size
    private func testA11ySizes() -> [TextFieldConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                intent: .neutral,
                state: .enabled,
                content: .smallText,
                placeholder: .small,
                leftContent: .empty,
                leftAddonContent: .empty,
                rightContent: .empty,
                rightAddonContent: .empty,
                isAddonsPadding: false,
                isAddonsSeparator: false,
                isClearButton: true,
                isFocused: false,
                isSecureEntry: false,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [TextFieldConfigurationSnapshotTests] {
        let withSideViews = Bool.allCases
        let clearButtons = Bool.allCases
        let isSecureEntries = Bool.allCases

        return withSideViews.flatMap { withSideView in
            clearButtons.flatMap { clearButton in
                isSecureEntries.map { isSecureEntry in
                    return .init(
                        scenario: self,
                        intent: .neutral,
                        state: .enabled,
                        content: .smallText,
                        placeholder: .small,
                        leftContent: withSideView ? .image : .empty,
                        leftAddonContent: withSideView ? .button : .empty,
                        rightContent: withSideView ? .image : .empty,
                        rightAddonContent: withSideView ? .button : .empty,
                        isAddonsPadding: true,
                        isAddonsSeparator: true,
                        isClearButton: clearButton,
                        isFocused: false,
                        isSecureEntry: isSecureEntry,
                        modes: Constants.Modes.all
                    )
                }
            }
        }
    }
}
