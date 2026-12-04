//
//  SparkInputOTP.swift
//  SparkComponentInputOTP
//
//  Created by robin.lemaire on 04/06/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
#if os(iOS)
import UIKit
#else
import AppKit
#endif
import SparkResources
@_spi(SI_SPI) import SparkCommon

/// The Input OTP component allows users to enter a one-time security code.
///
/// The component displays individual slots for each digit and supports 4, 6, or 8 digits configurations.
///
/// ## Example of usage
///
/// ### Default (6 digits)
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var otpValue: String = ""
///
///     var body: some View {
///         SparkInputOTP(value: self.$otpValue)
///             .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ### With 4 digits
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var otpValue: String = ""
///
///     var body: some View {
///         SparkInputOTP(value: self.$otpValue)
///             .sparkTheme(self.theme)
///             .sparkInputOTPDigits(.four)
///     }
/// }
/// ```
///
/// ### With error state
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var otpValue: String = ""
///     @State private var hasError: Bool = false
///
///     var body: some View {
///         SparkInputOTP(value: self.$otpValue)
///             .sparkTheme(self.theme)
///             .sparkInputOTPOnError(self.hasError)
///     }
/// }
/// ```
///
/// ### With completion handler
///
/// ```swift
/// struct MyView: View {
///     let theme: SparkTheming.Theme = MyTheme()
///     @State private var otpValue: String = ""
///
///     var body: some View {
///         SparkInputOTP(value: self.$otpValue) { completedValue in
///             // Perform validation or submit the OTP
///         }
///         .sparkTheme(self.theme)
///     }
/// }
/// ```
///
/// ## EnvironmentValues
///
/// This component use some EnvironmentValues :
/// - **theme** : ``sparkTheme(_:)`` (View extension)
/// - **digits** : ``sparkInputOTPDigits(_:)`` (View extension)
/// - **codeType** : ``sparkInputOTPCodeType(_:)`` (View extension)
/// - **onError** : ``sparkInputOTPOnError(_:)`` (View extension)
///
/// > If theses values are not set, default values will be applied.
///
/// > **YOU MUST PROVIDE ``sparkTheme(_:)``**
///
/// ## Accessibility
///
/// You should set an **accessibilityLabel** to give context to screen readers.
///
/// ## Rendering
///
/// ### Digits
///
/// | Default (6 digits) | 4 digits | 8 digits |
/// |:---:|:---:|:---:|
/// | ![6 digits.](inputOTP_digits_six.png) | ![4 digits.](inputOTP_digits_four.png) | ![8 digits.](inputOTP_digits_eight.png) |
///
/// ### Code Types
///
/// | Default (number) | Letter | Alphanumeric |
/// |:---:|:---:|:---:|
/// | ![Number code type.](inputOTP_codetypes_number.png) | ![Letter code type.](inputOTP_codetypes_letter.png) | ![Alphanumeric code type.](inputOTP_codetypes_alphanumeric.png) |
///
/// ### States
///
/// | Default | On error | Disabled |
/// |:---:|:---:|:---:|
/// | ![Default state.](inputOTP_digits_six.png) | ![Error state.](inputOTP_onError.png) | ![Disabled state.](inputOTP_isDisabled.png) |
///
public struct SparkInputOTP: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme
    @Environment(\.inputOTPDigits) private var digits
    @Environment(\.inputOTPCodeType) private var codeType
    @Environment(\.inputOTPOnError) private var onError
    @Environment(\.isEnabled) private var isEnabled

    @Binding private var value: String

    private var onComplete: ((String) -> Void)?

    @FocusState private var isFocused: Bool
    /// The text typed in the hidden text field.
    /// Separated from the *value* to always push the validated text back into the text field
    /// (the rejected characters must not stay in the text field).
    @State private var text: String = ""
    @State private var invalidCharactersCount: Int = 0

    // MARK: - Initialization

    /// Create an Input OTP component with a binding value.
    ///
    /// - Parameters:
    ///   - value: The binding String value for the OTP code.
    ///   - onComplete: Optional closure called when the OTP input is complete (all digits are filled).
    ///
    /// ## Example of usage
    ///
    /// ```swift
    /// struct MyView: View {
    ///     let theme: SparkTheming.Theme = MyTheme()
    ///     @State private var otpValue: String = ""
    ///
    ///     var body: some View {
    ///         SparkInputOTP(value: self.$otpValue) { completedValue in
    ///             // Perform validation or submit the OTP
    ///         }
    ///         .sparkTheme(self.theme)
    ///     }
    /// }
    /// ```
    ///
    /// ## Rendering
    ///
    /// ![InputOTP rendering with 6 digits.](inputOTP_digits_six.png)
    ///
    public init(
        value: Binding<String>,
        onComplete: ((String) -> Void)? = nil
    ) {
        self._value = value
        self.onComplete = onComplete
    }

    // MARK: - View

    public var body: some View {
        ZStack {
            // Hidden text field for actual input
            TextField("", text: self.$text)
                #if os(iOS)
                .keyboardType(self.codeType.keyboardType)
                #endif
                .textContentType(.oneTimeCode)
                .disableAutocorrection(true)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                #endif
                .opacity(.zero)
                .focused(self.$isFocused)
                .disabled(!self.isEnabled)

            // Visual representation
            SparkHStack(spacing: self.theme.layout.spacing) {
                ForEach(0..<self.digits.rawValue, id: \.self) { index in
                    if self.digits.showSeparator(at: index) {
                        self.separatorView
                    }
                    self.slotView(at: index)
                }
            }
            .inputOTPPadding()
            .contextMenu {
                Button(action: self.handlePaste) {
                    Label {
                        Text(String.contextMenuPasteAction)
                    } icon: {
                        Image(spark: \.copyOutline)
                    }
                }
            }
            .onTapGesture(
                count: 2,
                perform: self.handlePaste
            )
            .onTapGesture(count: 1) {
                self.isFocused = true
            }
        }
        .inputOTPOpacity()
        .sparkSensoryFeedback(
            .error,
            trigger: self.onError,
            condition: { oldValue, newValue in
                oldValue != newValue && newValue
            }
        )
        .sparkSensoryFeedback(
            .impact(style: .light),
            trigger: self.value,
            condition: { oldValue, newValue in
                oldValue != newValue
            }
        )
        .sparkSensoryFeedback(
            .error,
            trigger: self.invalidCharactersCount,
            condition: { oldValue, newValue in
                oldValue != newValue
            }
        )
        .accessibilityIdentifier(InputOTPAccessibilityIdentifier.view)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            digits: self.digits,
            codeType: self.codeType
        )
        .accessibilityValue(
            value: self.value,
            digits: self.digits,
            codeType: self.codeType,
            onError: self.onError
        )
        .accessibilityHint(
            value: self.value,
            digits: self.digits,
            codeType: self.codeType,
            onError: self.onError
        )
        .accessibilityAddTraits(.updatesFrequently)
        .accessibilityAddTraits(.allowsDirectInteraction)
        .accessibilityActions {
            if !self.value.isEmpty {
                Button(String.accessibilityClearAllAction) {
                    self.handleClearAll()
                }
            }
            if self.pasteboardString != nil {
                Button(String.accessibilityPasteAction) {
                    self.handlePaste()
                }
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.large)
        .sparkVisualIdentification()
        .onAppear {
            self.text = self.value
            self.isFocused = true
        }
        .onChange(of: self.text) { _, newText in
            // Text typed in the text field.
            // If invalid, the text is replaced: the text field is refreshed
            // and the rejected characters are removed from it.
            let validatedText = self.validate(newText)
            guard validatedText == newText else {
                self.text = validatedText
                return
            }

            if self.value != validatedText {
                self.value = validatedText
            }
        }
        .onChange(of: self.value) { _, newValue in
            // Value set from outside the text field (binding, paste, clear, ...)
            let validatedValue = self.validate(newValue)
            guard validatedValue == newValue else {
                self.value = validatedValue
                return
            }

            if self.text != validatedValue {
                self.text = validatedValue
            }

            if validatedValue.count == self.digits.rawValue {
                self.isFocused = false
                self.onComplete?(validatedValue)
            }
        }
    }

    // MARK: - Private Views

    private var separatorView: some View {
        Capsule()
            .inputOTPSeparator()
    }

    private func slotView(at index: Int) -> some View {
        InputOTPSlot(
            value: self.value.slotValue(at: index),
            onError: self.onError,
            isFocus: self.isFocused && index == self.value.count
        )
    }

    // MARK: - Private Helpers

    private var pasteboardString: String? {
        #if os(iOS)
        return UIPasteboard.general.string
        #else
        return NSPasteboard.general.string(forType: .string)
        #endif
    }

    private func handlePaste() {
        guard let pastedString = self.pasteboardString else { return }
        self.value = pastedString
        self.isFocused = true
    }

    private func handleClearAll() {
        self.value = ""
        self.isFocused = true
    }

    /// Validate (filter, truncate and uppercase) the string
    /// and trigger the error feedback if some characters are invalid.
    private func validate(_ string: String) -> String {
        let validatedResult = string.validated(
            codeType: self.codeType,
            digits: self.digits
        )

        if validatedResult.hadInvalidCharacters {
            self.invalidCharactersCount += 1
        }

        return validatedResult.value
    }
}
