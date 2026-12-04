//
//  FormFieldShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFormField

/// The Spark form field built from a ``FormFieldShowcaseModel``.
struct FormFieldShowcaseComponentView: View {

    // MARK: - Properties

    let model: FormFieldShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isAlertPresented = false

    @State private var checkboxSelectedIDs: [Int] = []
    @State private var radioButtonSelectedID: Int?
    @State private var stepperValue: Int = 50
    @State private var text: String = ""

    // MARK: - View

    var body: some View {
        self.formField()
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
            .alertAction(.displayTapFrom("FormField"), showAlert: self.$isAlertPresented)
    }

    // MARK: - Form Field

    private func formField() -> FormFieldView<some View> {
        var formField = FormFieldView(
            theme: self.theme,
            feedbackState: self.model.feedbackState,
            title: self.model.title.nilIfEmpty,
            helper: self.model.helper.nilIfEmpty,
            helperImage: self.model.helperIcon.map { Image(icon: $0) },
            isRequired: self.model.isRequired,
            component: {
                self.component()
            }
        )

        // Clear button
        if let icon = self.model.clearButtonIcon {
            formField = formField.clearButton(
                title: self.model.clearButtonTitle.nilIfEmpty,
                icon: Image(icon: icon),
                action: { self.isAlertPresented = true }
            )
        }

        // Counter
        if self.model.isCounter, self.model.componentType.isSecondaryHelper {
            formField = formField.counter(on: self.text, limit: self.model.counterLimit)
        }

        // Accessibility
        if let label = self.model.titleAccessibilityLabel.nilIfEmpty {
            formField = formField.titleAccessibilityLabel(label)
        }
        if let label = self.model.clearButtonAccessibilityLabel.nilIfEmpty {
            formField = formField.clearButtonAccessibilityLabel(label)
        }
        if let label = self.model.helperAccessibilityLabel.nilIfEmpty {
            formField = formField.helperAccessibilityLabel(label)
        }
        if let label = self.model.secondaryHelperAccessibilityLabel.nilIfEmpty {
            formField = formField.secondaryHelperAccessibilityLabel(label)
        }
        if let value = self.model.secondaryHelperAccessibilityValue.nilIfEmpty {
            formField = formField.secondaryHelperAccessibilityValue(value)
        }

        return formField
    }

    // MARK: - Component

    @ViewBuilder
    private func component() -> some View {
        switch self.model.componentType {
        // Checkbox group
        case .checkbox:
            SparkCheckboxGroup(
                selectedIDs: self.$checkboxSelectedIDs,
                items: Self.itemIDs.map { id in
                    CheckboxGroupItem(id: id, title: "Checkbox \(id)")
                }
            )

        // Radio group
        case .radioButton:
            SparkRadioGroup(
                selectedID: self.$radioButtonSelectedID,
                items: Self.itemIDs.map { id in
                    RadioGroupItem(id: id, title: "Radio button \(id)")
                }
            )

        // Stepper
        case .stepper:
            SparkStepper(
                value: self.$stepperValue,
                in: 0...100,
                step: 1
            )

        // Text editor
        case .textEditor:
            SparkTextEditor(
                "Placeholder",
                text: self.$text
            )
            .frame(height: 80)

        // Text field
        case .textField:
            SparkTextField(
                "Placeholder",
                text: self.$text
            )
        }
    }

    // MARK: - Constants

    private static let itemIDs = [1, 2, 3]
}
