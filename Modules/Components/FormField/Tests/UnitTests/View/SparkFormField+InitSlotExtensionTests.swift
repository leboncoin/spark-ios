//
//  SparkFormField+InitSlotExtensionTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentFormField
import SwiftUI

@MainActor
struct SparkFormFieldInitSlotExtensionTests {

    // MARK: - Tests

    @Test("Init with all slots should use the custom views")
    func initWithAllSlots() {
        let formField: SparkFormField<Label<Text, Image>, Text, Text, SparkFormFieldCounter, Text> = SparkFormField(
            clearAction: {},
            title: { Label("Title", systemImage: "star") },
            description: { Text("Description") },
            helper: { Text("Helper") },
            counter: { SparkFormFieldCounter(value: 0, limit: 10) },
            content: { Text("Content") }
        )
        _ = formField
    }

    @Test("Missing slots should be EmptyView")
    func missingSlotsShouldBeEmptyView() {
        let onlyContent: SparkFormField<EmptyView, EmptyView, EmptyView, EmptyView, Text> = SparkFormField(
            content: { Text("Content") }
        )
        let descriptionOnly: SparkFormField<EmptyView, Text, EmptyView, EmptyView, Text> = SparkFormField(
            description: { Text("Description") },
            content: { Text("Content") }
        )
        _ = (onlyContent, descriptionOnly)
    }
}
