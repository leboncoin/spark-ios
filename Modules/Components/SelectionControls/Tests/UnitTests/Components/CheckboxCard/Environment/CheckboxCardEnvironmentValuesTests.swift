//
//  CheckboxCardEnvironmentValuesTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
@testable import SparkComponentSelectionControls

@Suite("Checkbox Card Environment Values Tests")
struct CheckboxCardEnvironmentValuesTests {

    // MARK: - Properties

    private let values = EnvironmentValues()

    // MARK: - Tests

    @Test("Context default value should be collecting")
    func contextDefaultValueShouldBeCollecting() {
        #expect(self.values.checkboxCardContext == .collecting)
    }

    @Test("Group default value should be empty")
    func groupDefaultValueShouldBeEmpty() {
        #expect(self.values.checkboxCardGroup.tags.isEmpty)
    }

    @Test("Orientation default value should be horizontal")
    func orientationDefaultValueShouldBeHorizontal() {
        #expect(self.values.checkboxCardOrientation == .horizontal)
    }

    @Test("Is Checkbox Hidden default value should be false")
    func checkboxCardIsCheckboxHiddenDefaultValueShouldBeFalse() {
        #expect(self.values.checkboxCardIsCheckboxHidden == false)
    }
}
