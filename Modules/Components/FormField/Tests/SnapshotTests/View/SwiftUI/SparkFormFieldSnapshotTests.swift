//
//  SparkFormFieldSnapshotTests.swift
//  SparkComponentFormFieldSnapshotTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
import SnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
@testable import SparkComponentFormField
import SparkTheming
import SparkTheme

@MainActor
@Suite(.sparkConfiguration)
struct SparkFormFieldSnapshotTests: SwiftUIComponentSnapshotTesting {

    // MARK: - Type Alias

    private typealias Constants = FormFieldSnapshotConstants

    // MARK: - Properties

    private let theme: any Theme = SparkTheme.shared

    // MARK: - Tests

    @Test("Spark form field snapshot", arguments: SparkFormFieldScenarioSnapshotTests.allCases)
    func test(scenario: SparkFormFieldScenarioSnapshotTests) async {
        for configuration in scenario.configuration() {
            let view = self.formField(configuration)
                .sparkFormFieldState(configuration.state)
                .sparkFormFieldIsRequired(configuration.isRequired)
                .sparkFormFieldRequiredStyle(configuration.requiredStyle)
                .sparkTheme(self.theme)
                .disabled(!configuration.isEnabled)
                .frame(width: Constants.maxWidth)
                .fixedSize(horizontal: false, vertical: true)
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

    // MARK: - Methods

    @ViewBuilder
    private func formField(
        _ configuration: SparkFormFieldConfigurationSnapshotTests
    ) -> some View {
        switch configuration.initType {
        case .main, .string: SparkFormFieldInitSnapshotTests.string(
            configuration,
            counter: self.counter(),
            content: self.content(),
            clearAction: self.clearAction(configuration)
        )
        case .slot: SparkFormFieldInitSnapshotTests.slot(
            configuration,
            counter: self.counter(),
            content: self.content(),
            clearAction: self.clearAction(configuration)
        )
        }
    }

    // MARK: - Getter

    func counter() -> SparkFormFieldCounter {
        return SparkFormFieldCounter(
            value: Constants.Counter.text.count,
            limit: Constants.Counter.limit
        )
    }

    func content() -> some View {
        return TextField("Your email", text: .constant(Constants.Counter.text))
            .textFieldStyle(.roundedBorder)
    }

    private func clearAction(
        _ configuration: SparkFormFieldConfigurationSnapshotTests
    ) -> (@MainActor () -> Void)? {
        guard configuration.isClearButton else {
            return nil
        }

        return {}
    }
}
