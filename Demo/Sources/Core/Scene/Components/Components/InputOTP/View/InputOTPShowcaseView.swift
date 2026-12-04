//
//  InputOTPShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentInputOTP

/// The documentation page of the input OTP, with one section for each property.
/// The Spark input OTP is implemented directly by ``InputOTPShowcaseComponentView``.
struct InputOTPShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = InputOTPShowcaseModel
    typealias Code = InputOTPShowcaseCode

    // MARK: - Properties

    /// The model of the playground input OTP, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .inputOTPTitle,
            documentationLinks: InputOTPDocumentationLinks(),
            componentView: {
                InputOTPShowcaseComponentView(model: self.model)
            },
            configurationView: {
                InputOTPShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension InputOTPShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Digits
        self.property(
            title: .inputOTPDigitsTitle,
            description: .inputOTPDigitsDescription,
            keyPath: \.digits,
            values: InputOTPDigits.allCases,
            modifiers: { _ in [.digits] }
        )

        // Code type
        self.property(
            title: .inputOTPCodeTypeTitle,
            description: .inputOTPCodeTypeDescription,
            keyPath: \.codeType,
            values: InputOTPCodeType.allCases,
            modifiers: { _ in [.codeType] }
        )

        // Completion
        self.property(
            title: .inputOTPCompletionTitle,
            description: .inputOTPCompletionDescription,
            keyPath: \.isCompletion,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // On error
        self.property(
            title: .inputOTPOnErrorTitle,
            description: .inputOTPOnErrorDescription,
            keyPath: \.onError,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.onError] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Enabled
        self.property(
            title: .showcaseEnabledTitle,
            description: .showcaseEnabledDescription,
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
        )
    }

    // MARK: - Property

    /// - Parameters:
    ///   - model: The model with the other required properties set.
    ///   - keyPath: The documented property.
    ///   - values: All the values displayed side by side. If *nil*, only the selected value is displayed.
    ///   - modifiers: The modifiers added in the code.
    func property<Value: Hashable>(
        title: String,
        description: String,
        model: Model = .init(),
        keyPath: WritableKeyPath<Model, Value>,
        values: [Value]?,
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                InputOTPShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }

    static func boolName(_ value: Bool) -> String {
        value ? .yes : .no
    }
}
