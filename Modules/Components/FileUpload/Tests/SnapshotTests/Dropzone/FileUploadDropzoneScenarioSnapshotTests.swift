//
//  FileUploadDropzoneScenarioSnapshotTests.swift
//  SparkComponentFileUploadSnapshotTests
//
//  Created by robin.lemaire on 28/04/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

@testable import SparkComponentFileUpload
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
import SparkTheme
import UIKit
import SwiftUI

enum FileUploadDropzoneScenarioSnapshotTests: String, CaseIterable {
    case testContentTypes
    case testA11ySizes
    case testModes
    case documentation

    // MARK: - Type Alias

    typealias Constants = ComponentSnapshotTestConstants

    // MARK: - Properties

    var isDocumentation: Bool {
        self == .documentation
    }

    // MARK: - Configurations

    func configuration() -> [FileUploadDropzoneConfigurationSnapshotTests] {
        switch self {
        case .testContentTypes:
            return self.testContentTypes()
        case .testA11ySizes:
            return self.testA11ySizes()
        case .testModes:
            return self.testModes()
        case .documentation:
            return self.documentation()
        }
    }

    // MARK: - Scenarios

    /// ContentTypes
    ///
    /// Description: To test all content types
    private func testContentTypes() -> [FileUploadDropzoneConfigurationSnapshotTests] {
        let hasIconValues: [Bool] = [false, true]
        let contentTypes = FileUploadDropzoneContentType.allCases

        return hasIconValues.flatMap { _ in
            contentTypes.map { type in
                    .init(
                        scenario: self,
                        contentType: type
                    )
            }
        }
    }

    /// A11ySizes
    ///
    /// Description: To test a11y sizes
    private func testA11ySizes() -> [FileUploadDropzoneConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                sizes: Constants.Sizes.all
            )
        ]
    }

    /// Modes
    ///
    /// Description: To test modes
    private func testModes() -> [FileUploadDropzoneConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                modes: Constants.Modes.all
            )
        ]
    }

    // MARK: - Documentation

    // Used to generate screenshot for Documentation
    private func documentation() -> [FileUploadDropzoneConfigurationSnapshotTests] {
        return [
            .init(
                scenario: self,
                documentationName: "default"
            )
        ]
    }
}
