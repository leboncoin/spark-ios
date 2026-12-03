//
//  CheckboxScenarioSnapshotTests.swift
//  SparkComponentCheckbox
//
//  Created by alican.aycil on 12.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentCheckbox
@_spi(SI_SPI) import SparkCommonSnapshotTesting

enum CheckboxScenarioSnapshotTests: String, CaseIterable {
    case testIntents
    case testStates
    case testLabelResilience
    case testA11ySizes

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration(isSwiftUIComponent: Bool = false) -> [CheckboxConfigurationSnapshotTests] {
        switch self {
        case .testIntents:
            return self.testIntents()
        case .testStates:
            return self.testStates(isSwiftUIComponent: isSwiftUIComponent)
        case .testLabelResilience:
            return self.testLabelResilience()
        case .testA11ySizes:
            return self.testA11ySizes()
        }
    }

    // MARK: - Scenarios

    /// Intents
    ///
    /// Description: To test all intents
    private func testIntents() -> [CheckboxConfigurationSnapshotTests] {
        let intents = CheckboxIntent.allCases

        return intents.map { intent in
            return .init(
                scenario: self,
                intent: intent,
                selectionState: .selected,
                state: .enabled,
                alignment: .left,
                textType: .normal,
                image: UIImage.mock,
                modes: Constants.Modes.all,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// States
    ///
    /// Description: To test all states (content and component)
    private func testStates(isSwiftUIComponent: Bool) -> [CheckboxConfigurationSnapshotTests] {
        let selectionStates = CheckboxSelectionState.allCases
        let states = isSwiftUIComponent ? [.enabled, .disabled] : CheckboxState.allCases

        return selectionStates.flatMap { selectionState in
            states.map { state in
                return CheckboxConfigurationSnapshotTests.init(
                    scenario: self,
                    intent: .main,
                    selectionState: selectionState,
                    state: state,
                    alignment: .left,
                    textType: .normal,
                    image: UIImage.mock,
                    modes: Constants.Modes.all,
                    sizes: Constants.Sizes.default
                )
            }
        }
    }

    /// LabelResilience
    ///
    /// Description: To test label resilience
    private func testLabelResilience() -> [CheckboxConfigurationSnapshotTests] {
        let texts = TextType.allCases
        let alignments = CheckboxAlignment.allCases

        return texts.flatMap { text in
            alignments.map { alignment in
                return CheckboxConfigurationSnapshotTests.init(
                    scenario: self,
                    intent: .main,
                    selectionState: .selected,
                    state: .enabled,
                    alignment: alignment,
                    textType: text,
                    image: UIImage.mock,
                    modes: Constants.Modes.default,
                    sizes: Constants.Sizes.default
                )
            }
        }
    }

    /// A11ySizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [CheckboxConfigurationSnapshotTests] {
        return [.init(
            scenario: self,
            intent: .main,
            selectionState: .unselected,
            state: .enabled,
            alignment: .right,
            textType: .long,
            image: UIImage.mock,
            modes: Constants.Modes.default,
            sizes: Constants.Sizes.all
        )]
    }
}

private extension UIImage {
    static let mock: UIImage = UIImage(systemName: "checkmark")?.withRenderingMode(.alwaysTemplate) ?? UIImage()
}
