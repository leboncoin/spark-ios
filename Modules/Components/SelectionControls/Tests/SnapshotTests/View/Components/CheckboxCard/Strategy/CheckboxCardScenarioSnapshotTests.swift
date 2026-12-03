//
//  CheckboxCardScenarioSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentSelectionControls
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting

enum CheckboxCardScenarioSnapshotTests: String, CaseIterable {
    case orientationsAndContents
    case intents
    case disabled
    case a11ySizes
    case modes
    case pressed
    case longText
    case checkboxHidden
    case multipleSelection
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [CheckboxCardConfigurationSnapshotTests] {
        return switch self {
        case .orientationsAndContents: self.orientationsAndContents()
        case .intents: self.intents()
        case .disabled: self.disabled()
        case .a11ySizes: self.a11ySizes()
        case .modes: self.modes()
        case .pressed: self.pressed()
        case .longText: self.longText()
        case .checkboxHidden: self.checkboxHidden()
        case .multipleSelection: self.multipleSelection()
        case .documentation: self.documentation()
        }
    }

    // MARK: - Scenarios

    /// To test all orientations with all contents.
    private func orientationsAndContents() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.flatMap { orientation in
            CheckboxCardContentSnapshotTests.allCases.map { content in
                .init(
                    scenario: self,
                    orientation: orientation,
                    content: content
                )
            }
        }
    }

    /// To test the non default intents (selected and unselected cards) for all orientations.
    private func intents() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.flatMap { orientation in
            SelectionControlsIntent.allCases
                .filter { $0 != .default }
                .map { intent in
                    .init(
                        scenario: self,
                        orientation: orientation,
                        intent: intent,
                        modes: Constants.Modes.all
                    )
                }
        }
    }

    /// To test the disabled cards (selected and unselected) for all orientations.
    private func disabled() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.map { orientation in
            .init(
                scenario: self,
                orientation: orientation,
                disabledIndexes: [0, 1],
                modes: Constants.Modes.all
            )
        }
    }

    /// To test a11y sizes.
    private func a11ySizes() -> [CheckboxCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// To test modes.
    private func modes() -> [CheckboxCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                modes: Constants.Modes.all
            )
        ]
    }

    /// To test the pressed card (unselected and selected) for all orientations.
    private func pressed() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.flatMap { orientation in
            [[], [0]].map { selection in
                .init(
                    scenario: self,
                    orientation: orientation,
                    selectedIndexes: selection,
                    isPressed: true,
                    modes: Constants.Modes.all
                )
            }
        }
    }

    /// To test the long texts with a11y sizes for all orientations.
    private func longText() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.map { orientation in
            .init(
                scenario: self,
                orientation: orientation,
                isLongText: true,
                sizes: Constants.Sizes.all
            )
        }
    }

    /// To test the hidden checkbox for all orientations with all contents.
    private func checkboxHidden() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.flatMap { orientation in
            CheckboxCardContentSnapshotTests.allCases.map { content in
                .init(
                    scenario: self,
                    orientation: orientation,
                    content: content,
                    isCheckboxHidden: true
                )
            }
        }
    }

    /// To test the selection of many cards (none, some and all) for all orientations.
    private func multipleSelection() -> [CheckboxCardConfigurationSnapshotTests] {
        return SelectionCardOrientation.allCases.flatMap { orientation in
            [[], [0, 2], [0, 1, 2]].map { selectedIndexes in
                .init(
                    scenario: self,
                    orientation: orientation,
                    selectedIndexes: selectedIndexes
                )
            }
        }
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [CheckboxCardConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                orientation: .horizontal,
                documentationName: "horizontal"
            ),
            .init(
                scenario: self,
                orientation: .vertical,
                documentationName: "vertical"
            ),
            .init(
                scenario: self,
                content: .titleDescriptionAndAddon,
                documentationName: "addon"
            ),
            .init(
                scenario: self,
                disabledIndexes: [0, 1],
                documentationName: "disabled"
            )
        ]
    }
}
