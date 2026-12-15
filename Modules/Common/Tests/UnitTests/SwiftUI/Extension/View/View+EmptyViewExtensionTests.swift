//
//  View+EmptyViewExtensionTests.swift
//  SparkCommonUnitTests
//
//  Created by Robin Lemaire on 14/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
@testable import SparkCommon

@MainActor
struct ViewEmptyViewExtensionTests {

    // MARK: - Tests

    @Test("Is empty view should be true with an EmptyView")
    func isEmptyViewShouldBeTrueWithAnEmptyView() {
        #expect(EmptyView().isEmptyView)
    }

    @Test("Is empty view should be false with a view")
    func isEmptyViewShouldBeFalseWithAView() {
        #expect(!Text("Text").isEmptyView)
    }

    @Test("Is empty view should be true with a nil optional view")
    func isEmptyViewShouldBeTrueWithANilOptionalView() {
        // GIVEN
        let text: String? = nil

        // WHEN
        let view = self.content(text)

        // THEN
        #expect(view.isEmptyView)
    }

    @Test("Is empty view should be false with a non nil optional view")
    func isEmptyViewShouldBeFalseWithANonNilOptionalView() {
        // GIVEN / WHEN
        let view = self.content("Text")

        // THEN
        #expect(!view.isEmptyView)
    }

    // MARK: - Getter

    @ViewBuilder
    private func content(_ text: String?) -> some View {
        if let text {
            Text(text)
        }
    }
}
