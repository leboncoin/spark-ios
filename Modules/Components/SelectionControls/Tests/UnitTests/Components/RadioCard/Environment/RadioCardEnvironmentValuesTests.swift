//
//  RadioCardEnvironmentValuesTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
@testable import SparkComponentSelectionControls

@Suite("Radio Card Environment Values Tests")
struct RadioCardEnvironmentValuesTests {

    // MARK: - Properties

    private let values = EnvironmentValues()

    // MARK: - Tests

    @Test("Context default value should be collecting")
    func contextDefaultValueShouldBeCollecting() {
        #expect(self.values.radioCardContext == .collecting)
    }

    @Test("Group default value should be empty")
    func groupDefaultValueShouldBeEmpty() {
        #expect(self.values.radioCardGroup.tags.isEmpty)
    }

    @Test("Orientation default value should be horizontal")
    func orientationDefaultValueShouldBeHorizontal() {
        #expect(self.values.radioCardOrientation == .horizontal)
    }

    @Test("Is Radio Button Hidden default value should be false")
    func radioCardIsRadioButtonHiddenDefaultValueShouldBeFalse() {
        #expect(self.values.radioCardIsRadioButtonHidden == false)
    }
}
