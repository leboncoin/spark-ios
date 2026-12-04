//
//  InputOTPShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentInputOTP

/// The values used to display an input OTP in the documentation page.
@Observable
final class InputOTPShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var value: String = ""
    var digits: InputOTPDigits = .default
    var codeType: InputOTPCodeType = .default
    var onError: Bool = false
    var isCompletion: Bool = false

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? InputOTPShowcaseModel else {
            return
        }

        self.value = model.value
        self.digits = model.digits
        self.codeType = model.codeType
        self.onError = model.onError
        self.isCompletion = model.isCompletion
    }
}
