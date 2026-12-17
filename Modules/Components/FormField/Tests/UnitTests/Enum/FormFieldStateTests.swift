//
//  FormFieldStateTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentFormField
import SwiftUI
import SparkResources

struct FormFieldStateTests {

    // MARK: - Tests

    @Test("All cases should return all states")
    func allCasesShouldReturnAllStates() {
        #expect(FormFieldState.allCases == [.default, .info, .success, .alert, .error])
    }

    @Test("Helper image should return expected image", arguments: FormFieldState.allCases)
    func helperImageShouldReturnExpectedImage(state: FormFieldState) {
        // GIVEN
        let expected: Image? = switch state {
        case .default: nil
        case .info: Image(spark: \.infoOutline)
        case .success: Image(spark: \.check)
        case .alert: Image(spark: \.warningOutline)
        case .error: Image(spark: \.alertOutline)
        }

        // WHEN / THEN
        #expect(state.helperImage == expected)
    }
}
