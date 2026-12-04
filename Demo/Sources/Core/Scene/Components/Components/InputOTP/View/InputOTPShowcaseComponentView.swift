//
//  InputOTPShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentInputOTP

/// The Spark input OTP built from an ``InputOTPShowcaseModel``.
struct InputOTPShowcaseComponentView: View {

    // MARK: - Properties

    let model: InputOTPShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    private var value: Binding<String> {
        Binding(
            get: { self.model.value },
            set: { self.model.value = $0 }
        )
    }

    // MARK: - View

    var body: some View {
        self.inputOTP()
            .sparkTheme(self.theme)
            .sparkInputOTPDigits(self.model.digits)
            .sparkInputOTPCodeType(self.model.codeType)
            .sparkInputOTPOnError(self.model.onError)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func inputOTP() -> some View {
        if self.model.isCompletion {
            // With completion
            SparkInputOTP(value: self.value) { _ in }
        } else {
            // Without completion
            SparkInputOTP(value: self.value)
        }
    }
}
