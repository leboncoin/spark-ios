//
//  SparkFormFieldInitSnapshotTests.swift
//  SparkComponentFormFieldSnapshotTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@testable import SparkComponentFormField

// swiftlint:disable cyclomatic_complexity function_body_length type_body_length
// Exhaustive switches: one case per init.

/// Build the form field with each String and slot init,
/// depending on the contents (title, description, helper, counter) of the configuration.
@MainActor
enum SparkFormFieldInitSnapshotTests {

    // MARK: - String

    @ViewBuilder
    static func string(
        _ configuration: SparkFormFieldConfigurationSnapshotTests,
        counter: SparkFormFieldCounter,
        content: some View,
        clearAction: (@MainActor () -> Void)?
    ) -> some View {
        let title = configuration.title.value(.title) ?? ""
        let description = configuration.description.value(.description) ?? ""
        let helper = configuration.helper.value(.helper) ?? ""

        switch (
            configuration.title != .none,
            configuration.description != .none,
            configuration.helper != .none,
            configuration.isCounter
        ) {
        case (false, false, false, true):
            SparkFormField(
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (false, false, true, false):
            SparkFormField(
                helper: helper,
                clearAction: clearAction,
                content: { content }
            )
        case (false, false, true, true):
            SparkFormField(
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (false, true, false, false):
            SparkFormField(
                description: description,
                clearAction: clearAction,
                content: { content }
            )
        case (false, true, false, true):
            SparkFormField(
                description: description,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (false, true, true, false):
            SparkFormField(
                description: description,
                helper: helper,
                clearAction: clearAction,
                content: { content }
            )
        case (false, true, true, true):
            SparkFormField(
                description: description,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (true, false, false, false):
            SparkFormField(
                title: title,
                clearAction: clearAction,
                content: { content }
            )
        case (true, false, false, true):
            SparkFormField(
                title: title,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (true, false, true, false):
            SparkFormField(
                title: title,
                helper: helper,
                clearAction: clearAction,
                content: { content }
            )
        case (true, false, true, true):
            SparkFormField(
                title: title,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (true, true, false, false):
            SparkFormField(
                title: title,
                description: description,
                clearAction: clearAction,
                content: { content }
            )
        case (true, true, false, true):
            SparkFormField(
                title: title,
                description: description,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (true, true, true, false):
            SparkFormField(
                title: title,
                description: description,
                helper: helper,
                clearAction: clearAction,
                content: { content }
            )
        case (true, true, true, true):
            SparkFormField(
                title: title,
                description: description,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { content }
            )
        case (false, false, false, false):
            SparkFormField(
                title: EmptyView(),
                description: EmptyView(),
                helper: EmptyView(),
                counter: EmptyView(),
                clearAction: clearAction,
                content: content
            )
        }
    }

    // MARK: - Slot

    @ViewBuilder
    static func slot(
        _ configuration: SparkFormFieldConfigurationSnapshotTests,
        counter: SparkFormFieldCounter,
        content: some View,
        clearAction: (@MainActor () -> Void)?
    ) -> some View {
        let title = configuration.title.value(.title) ?? ""
        let description = configuration.description.value(.description) ?? ""
        let helper = configuration.helper.value(.helper) ?? ""

        switch (
            configuration.title != .none,
            configuration.description != .none,
            configuration.helper != .none,
            configuration.isCounter
        ) {
        case (false, false, false, false):
            SparkFormField(
                clearAction: clearAction,
                content: { content }
            )
        case (false, false, false, true):
            SparkFormField(
                clearAction: clearAction,
                counter: { counter },
                content: { content }
            )
        case (false, false, true, false):
            SparkFormField(
                clearAction: clearAction,
                helper: { Text(helper) },
                content: { content }
            )
        case (false, false, true, true):
            SparkFormField(
                clearAction: clearAction,
                helper: { Text(helper) },
                counter: { counter },
                content: { content }
            )
        case (false, true, false, false):
            SparkFormField(
                clearAction: clearAction,
                description: { Text(description) },
                content: { content }
            )
        case (false, true, false, true):
            SparkFormField(
                clearAction: clearAction,
                description: { Text(description) },
                counter: { counter },
                content: { content }
            )
        case (false, true, true, false):
            SparkFormField(
                clearAction: clearAction,
                description: { Text(description) },
                helper: { Text(helper) },
                content: { content }
            )
        case (false, true, true, true):
            SparkFormField(
                clearAction: clearAction,
                description: { Text(description) },
                helper: { Text(helper) },
                counter: { counter },
                content: { content }
            )
        case (true, false, false, false):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                content: { content }
            )
        case (true, false, false, true):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                counter: { counter },
                content: { content }
            )
        case (true, false, true, false):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                helper: { Text(helper) },
                content: { content }
            )
        case (true, false, true, true):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                helper: { Text(helper) },
                counter: { counter },
                content: { content }
            )
        case (true, true, false, false):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                description: { Text(description) },
                content: { content }
            )
        case (true, true, false, true):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                description: { Text(description) },
                counter: { counter },
                content: { content }
            )
        case (true, true, true, false):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                description: { Text(description) },
                helper: { Text(helper) },
                content: { content }
            )
        case (true, true, true, true):
            SparkFormField(
                clearAction: clearAction,
                title: { Text(title) },
                description: { Text(description) },
                helper: { Text(helper) },
                counter: { counter },
                content: { content }
            )
        }
    }
}

// swiftlint:enable cyclomatic_complexity function_body_length type_body_length
