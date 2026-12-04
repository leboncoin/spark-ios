//
//  InputOTPShowcaseConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentInputOTP

/// The configuration of the playground input OTP.
struct InputOTPShowcaseConfigurationView: View {

    // MARK: - Properties

    @Bindable var model: InputOTPShowcaseModel

    // MARK: - View

    var body: some View {
        ComponentShowcaseConfigurationView(
            model: self.model,
            componentView: {
                InputOTPShowcaseComponentView(model: self.model)
            },
            mainItemsView: {
                self.configurationItemsView()
            }
        )
    }

    // MARK: - Items

    @ViewBuilder
    private func configurationItemsView() -> some View {
        EnumConfigurationItemView(
            name: "digits",
            values: InputOTPDigits.allCases,
            selectedValue: self.$model.digits
        )
        EnumConfigurationItemView(
            name: "code type",
            values: InputOTPCodeType.allCases,
            selectedValue: self.$model.codeType
        )
        ToggleConfigurationItemView(name: "on error", isOn: self.$model.onError)
        ToggleConfigurationItemView(name: "is completion", isOn: self.$model.isCompletion)
    }
}

#Preview {
    InputOTPShowcaseConfigurationView(model: .init())
}
