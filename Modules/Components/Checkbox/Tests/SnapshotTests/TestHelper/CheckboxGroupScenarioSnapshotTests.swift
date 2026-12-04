//
//  CheckboxGroupScenarioSnapshotTests.swift
//  SparkComponentCheckboxSnapshotTests
//
//  Created by alican.aycil on 16.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//
import UIKit
@testable import SparkComponentCheckbox
@_spi(SI_SPI) import SparkCommonSnapshotTesting

enum CheckboxGroupScenarioSnapshotTests: String, CaseIterable {
    case testSpacing
    case testAlignments
    case testItemsLabelResilience
    case testGroupLabelResilience
    case testA11ySizes

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Configurations

    func configuration() -> [CheckboxGroupConfigurationSnapshotTests] {
        switch self {
        case .testSpacing:
            return self.testSpacing()
        case .testAlignments:
            return self.testAlignments()
        case .testItemsLabelResilience:
            return self.testItemsLabelResilience()
        case .testGroupLabelResilience:
            return self.testGroupLabelResilience()
        case .testA11ySizes:
            return self.testA11ySizes()
        }
    }

    // MARK: - Scenarios

    /// Spacing
    ///
    /// Description: To test spacing
    private func testSpacing() -> [CheckboxGroupConfigurationSnapshotTests] {

        let alignments = CheckboxAlignment.allCases
        let items = [
            CheckboxGroupItemDefault(title: "Hello World", id: "1", selectionState: .selected, isEnabled: true),
            CheckboxGroupItemDefault(title: "This is the way.", id: "2", selectionState: .selected, isEnabled: true)
        ]

        return alignments.map { alignment in
            .init(
                scenario: self,
                intent: .main,
                alignment: alignment,
                axis: .vertical,
                items: items,
                image: UIImage.mock,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.default
            )
        }
    }

    /// Alignments
    ///
    /// Description: To test all aliggnments
    private func testAlignments() -> [CheckboxGroupConfigurationSnapshotTests] {

        let alignments = CheckboxAlignment.allCases
        let layouts: [CheckboxGroupLayout] = [.vertical, .horizontal]
        let items = [
            CheckboxGroupItemDefault(title: "Hello World", id: "1", selectionState: .unselected, isEnabled: true),
            CheckboxGroupItemDefault(title: "This is the way.", id: "2", selectionState: .unselected, isEnabled: true)
        ]

        return alignments.flatMap { alignment in
            layouts.map { layout in
                return .init(
                    scenario: self,
                    intent: .accent,
                    alignment: alignment,
                    axis: layout,
                    items: items,
                    image: UIImage.mock,
                    modes: Constants.Modes.default,
                    sizes: Constants.Sizes.default
                )
            }
        }
    }

    /// ItemsLabelResilience
    ///
    /// Description: To test labels content resilience (label of checkboxes)
    private func testItemsLabelResilience() -> [CheckboxGroupConfigurationSnapshotTests] {

        let alignments = CheckboxAlignment.allCases
        let layouts: [CheckboxGroupLayout] = [.vertical, .horizontal]
        let items = [
            CheckboxGroupItemDefault(title: "Hello World", id: "1", selectionState: .indeterminate, isEnabled: true),
            CheckboxGroupItemDefault(title: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", id: "2", selectionState: .indeterminate, isEnabled: true)
        ]

        return alignments.flatMap { alignment in
            layouts.map { layout in
                return .init(
                    scenario: self,
                    intent: .main,
                    alignment: alignment,
                    axis: layout,
                    items: items,
                    image: UIImage.mock,
                    modes: Constants.Modes.default,
                    sizes: Constants.Sizes.default
                )
            }
        }
    }

    /// GroupLabelResilience
    ///
    /// Description: To test label group content resilience
    private func testGroupLabelResilience() -> [CheckboxGroupConfigurationSnapshotTests] {
        let layouts: [CheckboxGroupLayout] = [.vertical, .horizontal]
        let itemsArray = [
            [
                CheckboxGroupItemDefault(title: "Hello World", id: "1", selectionState: .selected, isEnabled: true),
                CheckboxGroupItemDefault(title: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.", id: "2", selectionState: .selected, isEnabled: true)
            ]
        ]

        return layouts.flatMap { layout in
            itemsArray.map { items in
                return .init(
                    scenario: self,
                    intent: .support,
                    alignment: .left,
                    axis: layout,
                    items: items,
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
    private func testA11ySizes() -> [CheckboxGroupConfigurationSnapshotTests] {
        let layouts: [CheckboxGroupLayout] = [.vertical, .horizontal]
        let items = [CheckboxGroupItemDefault(title: "Hello World", id: "1", selectionState: .selected, isEnabled: true), CheckboxGroupItemDefault(title: "This is the way.", id: "2", selectionState: .selected, isEnabled: true)]

        return layouts.map { layout in
            .init(
                scenario: self,
                intent: .support,
                alignment: .left,
                axis: layout,
                items: items,
                image: UIImage.mock,
                modes: Constants.Modes.default,
                sizes: Constants.Sizes.all
            )
        }
    }

}

private extension UIImage {
    static let mock: UIImage = UIImage(systemName: "checkmark")?.withRenderingMode(.alwaysTemplate) ?? UIImage()
}
