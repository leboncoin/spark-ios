//
//  SparkFormFieldConfigurationSnapshotTests.swift
//  SparkComponentFormFieldSnapshotTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import UIKit
@testable import SparkComponentFormField
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting

struct SparkFormFieldConfigurationSnapshotTests {

    // MARK: - Properties

    let scenario: SparkFormFieldScenarioSnapshotTests

    var initType: SparkFormFieldInitTypeSnapshotTests = .main
    var state: FormFieldState = .default
    var title: SparkFormFieldTextSnapshotTests = .short
    var description: SparkFormFieldTextSnapshotTests = .none
    var helper: SparkFormFieldTextSnapshotTests = .short
    var isCounter: Bool = false
    var isRequired: Bool = false
    var requiredStyle: FormFieldRequiredStyle = .default
    var isClearButton: Bool = false
    var isEnabled: Bool = true

    var modes: [ComponentSnapshotTestMode] = ComponentSnapshotTestConstants.Modes.default
    var sizes: [UIContentSizeCategory] = ComponentSnapshotTestConstants.Sizes.default

    var documentationName: String?

    // MARK: - Name

    var name: String {
        guard self.documentationName == nil else {
            return ""
        }

        let parts: [String] = [
            self.initType != .main ? "\(self.initType)Init" : nil,
            "\(self.state)State",
            "\(self.title)Title",
            "\(self.description)Description",
            "\(self.helper)Helper",
            self.isCounter ? "withCounter" : nil,
            self.isRequired ? "isRequired-\(self.requiredStyle)" : nil,
            self.isClearButton ? "withClearButton" : nil,
            !self.isEnabled ? "disabled" : nil
        ].compactMap { $0 }

        return parts.joined(separator: "-")
    }

    var testName: String {
        return if let documentationName {
            "component" + (documentationName.isEmpty ? "" : "_" + documentationName)
        } else {
            self.scenario.rawValue
        }
    }
}

// MARK: - Init Type

enum SparkFormFieldInitTypeSnapshotTests: String, CaseIterable {
    /// The main (internal) init.
    case main
    /// The inits with the String parameters.
    case string
    /// The inits with the slot (ViewBuilder) parameters.
    case slot
}

// MARK: - Text

enum SparkFormFieldTextSnapshotTests: String, CaseIterable {
    case none
    case short
    case long

    // MARK: - Methods

    func value(_ type: SparkFormFieldTextTypeSnapshotTests) -> String? {
        return switch self {
        case .none: nil
        case .short: type.shortValue
        case .long: type.longValue
        }
    }
}

enum SparkFormFieldTextTypeSnapshotTests {
    case title
    case description
    case helper

    // MARK: - Properties

    var shortValue: String {
        return switch self {
        case .title: "Email"
        case .description: "Used to send you the confirmation."
        case .helper: "Please provide a valid email."
        }
    }

    var longValue: String {
        return switch self {
        case .title: "Your professional email address used by the company to contact you"
        case .description: "This email will be used to send you the confirmation and the delivery information."
        case .helper: "Please provide a valid email address with an @ and a domain, otherwise it fails."
        }
    }
}
