//
//  FormFieldScenarioSnapshotTestsDeprecated.swift
//  SparkComponentFormFieldSnapshotTests
//
//  Created by alican.aycil on 08.04.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentFormField
@_spi(SI_SPI) import SparkCommonSnapshotTesting

enum FormFieldScenarioSnapshotTestsDeprecated: String, CaseIterable {
    case testFeedbackStates
    case testTitleResilience
    case testRequired
    case testHelperResilience
    case testDisabled
    case testClearButton
    case testModes
    case testA11ySizes
    // case documentation

    // MARK: - Type Alias

    private typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        switch self {
        case .testFeedbackStates:
            return self.testFeedbackStates()
        case .testTitleResilience:
            return self.testTitleResilience()
        case .testRequired:
            return self.testRequired()
        case .testHelperResilience:
            return self.testHelperResilience()
        case .testDisabled:
            return self.testDisabled()
        case .testClearButton:
            return self.testClearButton()
        case .testModes:
            return self.testModes()
        case .testA11ySizes:
            return self.testA11ySizes()
        // case .documentation:
        //     return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// FeedbackStates
    ///
    /// Description: To test all feedback states
    private func testFeedbackStates() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let feedbackStates = FormFieldFeedbackState.allCases

        return feedbackStates.map { feedbackState in
            return .init(
                scenario: self,
                feedbackState: feedbackState,
                titleType: .short,
                clearButtonImageName: nil,
                helperType: .short,
                helperImageName: nil,
                isCounter: false,
                isRequired: false,
                isEnabled: true,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// TitleResilience
    ///
    /// Description: To test title's content resilience
    private func testTitleResilience() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let titleTypes = TextTypeDeprecated.allCases

        return titleTypes.map { titleType in
            return .init(
                scenario: self,
                feedbackState: .default,
                titleType: titleType,
                clearButtonImageName: nil,
                helperType: .short,
                helperImageName: nil,
                isCounter: true,
                isRequired: false,
                isEnabled: true,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// Required
    ///
    /// Description: To test required option
    private func testRequired() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        return [.init(
            scenario: self,
            feedbackState: .default,
            titleType: .long,
            clearButtonImageName: nil,
            helperType: .short,
            helperImageName: nil,
            isCounter: false,
            isRequired: true,
            isEnabled: true,
            modes: Constants.Modes.default,
            sizes: Constants.Sizes.default
        )]
    }

    /// HelperResilience
    ///
    /// Description: To test helper text's content resilience
    private func testHelperResilience() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let helperTypes = TextTypeDeprecated.allCases

        let imagesNames: [String?] = [
            "infinity.circle",
            nil
        ]

        let isCounters: [Bool] = [true, false]

        return helperTypes.flatMap { helperType in
            imagesNames.flatMap { imageName in
                isCounters.map { isCounter in
                    return .init(
                        scenario: self,
                        feedbackState: .error,
                        titleType: .short,
                        clearButtonImageName: nil,
                        helperType: helperType,
                        helperImageName: imageName,
                        isCounter: isCounter,
                        isRequired: false,
                        isEnabled: true,
                        modes: Constants.Modes.default,
                        sizes: Constants.Sizes.default
                    )
                }
            }
        }
    }

    /// Disabled
    ///
    /// Description: To test disabled state
    private func testDisabled() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let feedbackStates = FormFieldFeedbackState.allCases

        return feedbackStates.map { feedbackState in
            return .init(
                scenario: self,
                feedbackState: feedbackState,
                titleType: .long,
                clearButtonImageName: nil,
                helperType: .long,
                helperImageName: "infinity.circle",
                isCounter: false,
                isRequired: false,
                isEnabled: false,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// ClearButton
    ///
    /// Description: To test clear button
    private func testClearButton() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let titleTypes = TextTypeDeprecated.allCases

        let imagesNames: [String?] = [
            "multiply.circle"
        ]

        return titleTypes.flatMap { titleType in
            imagesNames.map { imageName in
                return .init(
                    scenario: self,
                    feedbackState: .error,
                    titleType: titleType,
                    clearButtonImageName: imageName,
                    helperType: .none,
                    helperImageName: nil,
                    isCounter: false,
                    isRequired: false,
                    isEnabled: true,
                    modes: Constants.Modes.default,
                    sizes: Constants.Sizes.default
                )
            }
        }
    }

    /// Modes
    ///
    /// Description: To test dark & light mode
    private func testModes() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let feedbackStates = FormFieldFeedbackState.allCases

        return feedbackStates.map { feedbackState in
            return .init(
                scenario: self,
                feedbackState: feedbackState,
                titleType: .short,
                clearButtonImageName: nil,
                helperType: .short,
                helperImageName: nil,
                isCounter: false,
                isRequired: false,
                isEnabled: true,
                modes: [.dark],
                sizes: Constants.Sizes.default
            )
        }
    }

    /// A11ySizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
        let textTypes = TextTypeDeprecated.allCases.filter { $0 != .none }

        let imageName = "multiply.circle"

        let isCounters: [Bool] = [true, false]

        return textTypes.flatMap { textType in
            isCounters.map { isCounter in
                return .init(
                    scenario: self,
                    feedbackState: .error,
                    titleType: textType,
                    clearButtonImageName: imageName,
                    helperType: textType,
                    helperImageName: imageName,
                    isCounter: isCounter,
                    isRequired: true,
                    isEnabled: true,
                    modes: Constants.Modes.default,
                    sizes: Constants.Sizes.all
                )
            }
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
//    private func documentation() -> [FormFieldConfigurationSnapshotTestsDeprecated] {
//        let titles: [String?] = [
//            "Email (exemple@mail.fr)",
//            nil
//        ]
//
//        let clearButtons: [String?] = [
//            "multiply.circle",
//            nil
//        ]
//
//        let helpers: [String?] = [
//            "Please provide a valid email (exemple@mail.fr).",
//            nil
//        ]
//
//        let helperImageNames = [
//            "exclamationmark.circle",
//            nil
//        ]
//
//        let isCounters: [Bool] = [true, false]
//
//        return titles.flatMap { title in
//            clearButtons.flatMap { clearButton in
//                helpers.flatMap { helper in
//                    helperImageNames.flatMap { helperImageName in
//                        isCounters.map { isCounter in
//                            return .init(
//                                scenario: self,
//                                feedbackState: .default,
//                                titleType: title,
//                                clearButtonImageName: clearButton,
//                                helperType: helper,
//                                helperImageName: helperImageName,
//                                isCounter: isCounter,
//                                isRequired: true,
//                                isEnabled: true,
//                                modes: Constants.Modes.all,
//                                sizes: Constants.Sizes.all
//                            )
//                        }
//                    }
//                }
//            }
//        }
//    }
}
