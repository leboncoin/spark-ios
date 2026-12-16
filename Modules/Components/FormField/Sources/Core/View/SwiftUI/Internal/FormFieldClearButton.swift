//
//  FormFieldClearButton.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkResources
@_spi(SI_SPI) import SparkCommon

/// The clear button of the ``SparkFormField``.
struct FormFieldClearButton: View {

    // MARK: - Properties

    private let action: @MainActor () -> Void
    private let title: String = .clear
    private let icon = Image(spark: \.circleCrossFill)

    @Environment(\.theme) private var theme

    // MARK: - Initialization

    init(action: @escaping @MainActor () -> Void) {
        self.action = action
    }

    // MARK: - View

    var body: some View {
        Button(action: self.action) {
            SparkHStack(spacing: self.theme.layout.spacing) {
                Text(self.title)

                self.icon
                    .resizable()
                    .scaledToFit()
                    .sparkFrame(size: self.theme.size.icon)
                    .accessibilityHidden(true)
            }
            .formFieldClearButton()
        }
        .buttonStyle(.plain)
        .accessibilityShowsLargeContentViewer {
            self.icon
            Text(self.title)
        }
    }
}
