//
//  SparkCheckboxCardGroupSnapshotTests.swift
//  SparkComponentSelectionControlsSnapshotTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
import SnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
@testable import SparkComponentSelectionControls
import SparkTheming
import SparkTheme

@MainActor
@Suite(.sparkConfiguration)
struct SparkCheckboxCardGroupSnapshotTests: SwiftUIComponentSnapshotTesting {

    // MARK: - Properties

    private let theme: any Theme = SparkTheme.shared

    // MARK: - Tests

    @Test("Spark checkbox card group snapshot", arguments: CheckboxCardScenarioSnapshotTests.allCases)
    func test(scenario: CheckboxCardScenarioSnapshotTests) async {
        let configurations = scenario.configuration()

        for configuration in configurations {
            let view = self.component(configuration: configuration)
                .sparkCheckboxCardOrientation(configuration.orientation)
                .sparkCheckboxIntent(configuration.intent)
                .sparkCheckboxCardIsCheckboxHidden(configuration.isCheckboxHidden)
                .sparkTheme(self.theme)
                .frame(width: 350)
                .padding(.vertical, 8)
                .background(.background)
                .sparkIsSnapshot(true)

            await self.assertSnapshot(
                matching: view,
                named: configuration.name,
                modes: configuration.modes,
                sizes: configuration.sizes,
                testName: configuration.testName,
                forDocumentation: scenario.isDocumentation
            )
        }
    }

    // MARK: - Component

    @ViewBuilder
    private func component(configuration: CheckboxCardConfigurationSnapshotTests) -> some View {
        if configuration.isPressed {
            // The pressed state can't be triggered from the group
            SelectionCardView(
                orientation: configuration.orientation,
                intent: configuration.intent,
                isControlHidden: configuration.isCheckboxHidden,
                title: self.title(at: 0, configuration: configuration),
                description: self.description(at: 0, configuration: configuration),
                isSelected: configuration.selectedIndexes.contains(0),
                isPressed: true,
                control: {
                    SparkCheckbox(isSelected: .constant(configuration.selectedIndexes.contains(0)))
                        .checkboxIsPressed(true)
                },
                addon: { EmptyView() }
            )
        } else {
            SparkCheckboxCardGroup(selection: .constant(Set(configuration.selectedIndexes))) {
                ForEach(0..<3, id: \.self) { index in
                    if configuration.content.isSlot {
                        SparkCheckboxCard(tag: index) {
                            SlotView(title: self.title(at: index, configuration: configuration))
                        }
                        .disabled(configuration.disabledIndexes.contains(index))
                    } else if configuration.content.hasAddon {
                        SparkCheckboxCard(
                            tag: index,
                            title: self.title(at: index, configuration: configuration),
                            description: self.description(at: index, configuration: configuration)
                        ) {
                            AddonView()
                        }
                        .disabled(configuration.disabledIndexes.contains(index))
                    } else {
                        SparkCheckboxCard(
                            tag: index,
                            title: self.title(at: index, configuration: configuration),
                            description: self.description(at: index, configuration: configuration)
                        )
                        .disabled(configuration.disabledIndexes.contains(index))
                    }
                }
            }
        }
    }

    // MARK: - Getter

    private func title(at index: Int, configuration: CheckboxCardConfigurationSnapshotTests) -> String {
        guard !configuration.isLongText else {
            return "Carte bancaire, virement bancaire ou portefeuille numérique au choix"
        }

        let titles = ["Carte bancaire", "Virement bancaire", "Portefeuille numérique"]
        return titles[index % titles.count]
    }

    private func description(at index: Int, configuration: CheckboxCardConfigurationSnapshotTests) -> String? {
        guard configuration.content.hasDescription else {
            return nil
        }

        guard !configuration.isLongText else {
            return "Payez en toute sécurité avec votre carte de débit ou de crédit préférée, " +
                "sans frais supplémentaires et avec une confirmation immédiate de votre commande."
        }

        let descriptions = [
            "Payez en toute sécurité avec votre carte de débit ou de crédit préférée.",
            "Payez par virement depuis votre compte bancaire.",
            "Payez avec votre portefeuille numérique."
        ]
        return descriptions[index % descriptions.count]
    }
}

// MARK: - Slot

private struct SlotView: View {

    // MARK: - Properties

    let title: String

    // MARK: - View

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "creditcard")
                .accessibilityHidden(true)
            Text(self.title)
                .font(.body.bold())
            Spacer(minLength: 0)
            Text("Slot")
                .font(.caption)
                .padding(.horizontal, 8)
                .padding(.vertical, 2)
                .background(Capsule().fill(.green.opacity(0.2)))
        }
    }
}

// MARK: - Addon

private struct AddonView: View {

    // MARK: - View

    var body: some View {
        Text("Addon")
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(Capsule().fill(.blue.opacity(0.2)))
    }
}
