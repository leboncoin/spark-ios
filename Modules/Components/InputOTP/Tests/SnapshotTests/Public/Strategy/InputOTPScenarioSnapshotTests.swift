//
//  InputOTPScenarioSnapshotTests.swift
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

enum InputOTPScenarioSnapshotTests: String, CaseIterable {
    case testValues
    case testDigits
    case testCodeTypes
    case testError
    case testEnabledStates
    case testModes
    case testA11ySizes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [InputOTPConfigurationSnapshotTests] {
        switch self {
        case .testValues:
            return self.testValues()
        case .testDigits:
            return self.testDigits()
        case .testCodeTypes:
            return self.testCodeTypes()
        case .testError:
            return self.testError()
        case .testEnabledStates:
            return self.testEnabledStates()
        case .testModes:
            return self.testModes()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// Values
    ///
    /// Description: Test all value variations from empty to full
    ///
    private func testValues() -> [InputOTPConfigurationSnapshotTests] {
        let values = ["", "1", "12", "123", "1234", "12345", "123456"]

        return values.map { value in
            .init(
                scenario: self,
                value: value
            )
        }
    }

    /// Digits
    ///
    /// Description: Test all digit configurations with mocked values
    ///
    private func testDigits() -> [InputOTPConfigurationSnapshotTests] {
        let digits = InputOTPDigits.allCases

        return digits.map { digit in
            .init(
                scenario: self,
                value: digit.valueMocked,
                digits: digit
            )
        }
    }

    /// CodeTypes
    ///
    /// Description: Test all code type configurations with mocked values
    ///
    private func testCodeTypes() -> [InputOTPConfigurationSnapshotTests] {
        let codeTypes = InputOTPCodeType.allCases

        return codeTypes.map { codeType in
            .init(
                scenario: self,
                value: codeType.valueMocked,
                codeType: codeType
            )
        }
    }

    /// Error
    ///
    /// Description: Test error state
    ///
    private func testError() -> [InputOTPConfigurationSnapshotTests] {
        let onErrorStates = [false, true]

        return onErrorStates.map { onError in
            .init(
                scenario: self,
                onError: onError
            )
        }
    }

    /// EnabledStates
    ///
    /// Description: Test enabled/disabled states
    ///
    private func testEnabledStates() -> [InputOTPConfigurationSnapshotTests] {
        let isEnabledStates = [true, false]

        return isEnabledStates.map { isEnabled in
            .init(
                scenario: self,
                isEnabled: isEnabled
            )
        }
    }

    /// Modes
    ///
    /// Description: Test all display modes
    ///
    private func testModes() -> [InputOTPConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                modes: Constants.Modes.all
            )
        ]
    }

    /// A11ySizes
    ///
    /// Description: Test all accessibility sizes
    ///
    private func testA11ySizes() -> [InputOTPConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    // MARK: - Documentation

    private func documentation() -> [InputOTPConfigurationSnapshotTests] {
        var items: [InputOTPConfigurationSnapshotTests] = []

        // All digits with mocked values
        for digits in InputOTPDigits.allCases {
            items.append(
                .init(
                    scenario: self,
                    value: digits.valueMocked,
                    digits: digits,
                    documentationName: "digits_\(digits)"
                )
            )
        }

        // All code types with mocked values
        for codeType in InputOTPCodeType.allCases {
            items.append(
                .init(
                    scenario: self,
                    value: codeType.valueMocked,
                    codeType: codeType,
                    documentationName: "codetypes_\(codeType)"
                )
            )
        }

        // OnError state
        items.append(
            .init(
                scenario: self,
                value: "12",
                onError: true,
                documentationName: "onError"
            )
        )

        // Disabled state
        items.append(
            .init(
                scenario: self,
                value: "2349",
                isEnabled: false,
                documentationName: "isDisabled"
            )
        )

        return items
    }
}
