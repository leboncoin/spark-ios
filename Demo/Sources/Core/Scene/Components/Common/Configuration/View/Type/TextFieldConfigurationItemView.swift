//
//  TextFieldConfigurationItemView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/01/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import SwiftUI

// MARK: - Type Alias

#if os(iOS)
typealias KeyboardType = UIKeyboardType
#else
enum KeyboardType {
    case `default`
    case numberPad
}
#endif

struct TextFieldConfigurationItemView: View {

    // MARK: - Properties

    let name: String
    let placeholder: String?
    let text: Binding<String>
    let keyboardType: KeyboardType
    let orientation: Orientation

    @FocusState private var focusedField: Bool

    // MARK: - Initialization

    init(
        name: String,
        placeholder: String? = nil,
        text: Binding<String>,
        keyboardType: KeyboardType = .default,
        orientation: Orientation = .horizontal
    ) {
        self.name = name
        self.placeholder = placeholder
        self.text = text
        self.keyboardType = keyboardType
        self.orientation = orientation
    }

    // MARK: - View

    var body: some View {
        ConfigurationItemView(
            name: self.name,
            spacing: .small,
            orientation: self.orientation
        ) {
            TextField(
                name: self.name,
                placeholder: self.placeholder,
                text: self.text,
                keyboardType: self.keyboardType
            )
            #if os(macOS)
            .labelsHidden()
            #endif
        }
    }
}

struct TextField: View {

    // MARK: - Properties

    let name: String
    let placeholder: String?
    let text: Binding<String>
    let keyboardType: KeyboardType

    @FocusState private var focusedField: Bool

    // MARK: - Initialization

    init(
        name: String,
        placeholder: String? = nil,
        text: Binding<String>,
        keyboardType: KeyboardType = .default
    ) {
        self.name = name
        self.placeholder = placeholder
        self.text = text
        self.keyboardType = keyboardType
    }

    // MARK: - View

    var body: some View {
        SwiftUI.TextField((self.placeholder ?? self.name).capitalized, text: self.text)
            .padding(.vertical, .xSmall)
            .padding(.horizontal, .small)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            #if os(iOS)
            .keyboardType(self.keyboardType)
            #endif
            .focused(self.$focusedField)
            .toolbarIfNeeded(
                from: self.keyboardType,
                focused: self.$focusedField,
                action: {
                    self.focusedField = false
                })
    }
}

// MARK: - Extension

private extension View {

    @ViewBuilder
    func toolbarIfNeeded(
        from keyboardType: KeyboardType,
        focused: FocusState<Bool>.Binding,
        action: @escaping () -> Void
    ) -> some View {
        #if os(iOS)
        self.toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                if keyboardType != .default, focused.wrappedValue {
                    Spacer()
                    Button("Done", action: action)
                }
            }
        }
        #else
        self
        #endif
    }
}
