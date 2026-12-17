//
//  SparkFormField+InitStringExtensionTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField
import SwiftUI

@MainActor
struct SparkFormFieldInitStringExtensionTests {

    // MARK: - Tests

    @Test("Init with all strings should use Text and SparkFormFieldCounter")
    func initWithAllStrings() {
        let formField: SparkFormField<Text, Text, Text, SparkFormFieldCounter, Text> = SparkFormField(
            title: "Title",
            description: "Description",
            helper: "Helper",
            counter: SparkFormFieldCounter(value: 0, limit: 10),
            clearAction: {},
            content: { Text("Content") }
        )
        _ = formField
    }

    @Test("Missing strings should be EmptyView")
    func missingStringsShouldBeEmptyView() {
        let titleOnly: SparkFormField<Text, EmptyView, EmptyView, EmptyView, Text> = SparkFormField(
            title: "Title",
            content: { Text("Content") }
        )
        let helperAndCounter: SparkFormField<EmptyView, EmptyView, Text, SparkFormFieldCounter, Text> = SparkFormField(
            helper: "Helper",
            counter: SparkFormFieldCounter(value: 0, limit: 10),
            content: { Text("Content") }
        )
        _ = (titleOnly, helperAndCounter)
    }
}
