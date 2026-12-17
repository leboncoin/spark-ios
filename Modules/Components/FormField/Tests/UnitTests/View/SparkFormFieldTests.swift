//
//  SparkFormFieldTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField
import SwiftUI

@MainActor
struct SparkFormFieldTests {

    // MARK: - Tests

    @Test("Has properties should be true when the contents are set")
    func hasPropertiesShouldBeTrueWhenTheContentsAreSet() {
        // GIVEN / WHEN
        let formField = SparkFormField(
            title: "Title",
            description: "Description",
            helper: "Helper",
            counter: SparkFormFieldCounter(value: 0, limit: 10),
            content: { Text("Content") }
        )

        // THEN
        #expect(formField.hasTitle)
        #expect(formField.hasDescription)
        #expect(formField.hasHelper)
        #expect(formField.hasCounter)
    }

    @Test("Has properties should be false when the contents are missing")
    func hasPropertiesShouldBeFalseWhenTheContentsAreMissing() {
        // GIVEN / WHEN
        let formField = SparkFormField(
            title: EmptyView(),
            description: EmptyView(),
            helper: EmptyView(),
            counter: EmptyView(),
            clearAction: nil,
            content: Text("Content")
        )

        // THEN
        #expect(!formField.hasTitle)
        #expect(!formField.hasDescription)
        #expect(!formField.hasHelper)
        #expect(!formField.hasCounter)
    }

    @Test("Has properties should match the single content")
    func hasPropertiesShouldMatchTheSingleContent() {
        // GIVEN / WHEN
        let titleOnly = SparkFormField(title: "Title", content: { Text("Content") })
        let helperOnly = SparkFormField(helper: "Helper", content: { Text("Content") })

        // THEN
        #expect(titleOnly.hasTitle && !titleOnly.hasDescription && !titleOnly.hasHelper && !titleOnly.hasCounter)
        #expect(!helperOnly.hasTitle && !helperOnly.hasDescription && helperOnly.hasHelper && !helperOnly.hasCounter)
    }
}
