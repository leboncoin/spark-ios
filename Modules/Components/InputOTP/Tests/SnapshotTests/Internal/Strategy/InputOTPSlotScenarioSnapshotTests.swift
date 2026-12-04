//
//  InputOTPSlotScenarioSnapshotTests.swift
//  SparkComponentInputOTPSnapshotTests
//
//  Created by robin.lemaire on 04/06/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentInputOTP
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum InputOTPSlotScenarioSnapshotTests: String, CaseIterable {
    case testContentsAndFocus

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        return false
    }

    // MARK: - Configurations

    func configuration() -> [InputOTPSlotConfigurationSnapshotTests] {
        switch self {
        case .testContentsAndFocus:
            return self.testContentsAndFocus()
        }
    }

    // MARK: - Scenarios

    /// ContentsAndFocus
    ///
    /// Description: Test all content with all isFocus states
    ///
    private func testContentsAndFocus() -> [InputOTPSlotConfigurationSnapshotTests] {
        let contents = InputOTPSlotContent.allCases
        let isFocusStates = [false, true]

        var configurations: [InputOTPSlotConfigurationSnapshotTests] = []

        for content in contents {
            for isFocus in isFocusStates {
                configurations.append(
                    .init(
                        scenario: self,
                        content: content,
                        isFocus: isFocus
                    )
                )
            }
        }

        return configurations
    }
}
