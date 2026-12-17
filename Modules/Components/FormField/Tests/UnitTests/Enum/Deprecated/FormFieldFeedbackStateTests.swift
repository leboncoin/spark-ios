//
//  FormFieldFeedbackStateTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField

struct FormFieldFeedbackStateTests {

    // MARK: - Tests

    @Test("All cases should return all feedback states")
    func allCasesShouldReturnAllFeedbackStates() {
        #expect(FormFieldFeedbackState.allCases == [.default, .error])
    }
}
