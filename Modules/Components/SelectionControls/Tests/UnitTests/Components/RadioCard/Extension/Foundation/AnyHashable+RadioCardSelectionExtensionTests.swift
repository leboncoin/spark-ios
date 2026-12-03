//
//  AnyHashable+RadioCardSelectionExtensionTests.swift
//  SparkComponentSelectionControlsUnitTests
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentSelectionControls

@Suite("AnyHashable Radio Card Selection Extension Tests")
struct AnyHashableRadioCardSelectionTests {

    // MARK: - Tests

    @Test("Radio card selection should return the tag when it is not the current selection")
    func radioCardSelectionShouldReturnTheTag() {
        #expect(AnyHashable(1).radioCardSelection(current: 0) == 1)
    }

    @Test("Radio card selection should return nil when the tag is the current selection")
    func radioCardSelectionShouldReturnNilWhenTheTagIsTheCurrentSelection() {
        #expect(AnyHashable(1).radioCardSelection(current: 1) == nil)
    }

    @Test("Radio card selection should return nil when the tag type is not the selection type")
    func radioCardSelectionShouldReturnNilWhenTheTagTypeIsNotTheSelectionType() {
        #expect(AnyHashable(Int64(1)).radioCardSelection(current: 0) == nil)
        #expect(AnyHashable("1").radioCardSelection(current: 0) == nil)
    }
}
