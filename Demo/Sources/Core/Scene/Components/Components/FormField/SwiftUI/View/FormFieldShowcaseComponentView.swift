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

    @State private var checkboxSelectedIDs: [Int] = []
    @State private var radioButtonSelectedID: Int?
    @State private var stepperValue: Int = 50
    @State private var text: String = ""

    // MARK: - View

    var body: some View {
        self.formField()
            .sparkFormFieldState(self.model.state)
            .sparkFormFieldIsRequired(self.model.isRequired)
            .sparkFormFieldRequiredStyle(self.model.requiredStyle)
            .sparkTheme(self.theme)
            .disabled(!self.model.isEnabled.value)
    }

    // MARK: - Form Field

    /// The form field never mixes Strings and slots, and has no optional String:
    /// the init depends on the displayed contents.
    @ViewBuilder
    private func formField() -> some View {
        let title = self.model.title.nilIfEmpty
        let description = self.model.descriptionText.nilIfEmpty
        let helper = self.model.helper.nilIfEmpty
        let counter = self.counter()
        let clearAction = self.clearActionIfNeeded()

        switch (title, description, helper, counter) {
        case (let title?, let description?, let helper?, let counter?):
            SparkFormField(
                title: title,
                description: description,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, let description?, let helper?, nil):
            SparkFormField(
                title: title,
                description: description,
                helper: helper,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, let description?, nil, let counter?):
            SparkFormField(
                title: title,
                description: description,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, let description?, nil, nil):
            SparkFormField(
                title: title,
                description: description,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, nil, let helper?, let counter?):
            SparkFormField(
                title: title,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, nil, let helper?, nil):
            SparkFormField(
                title: title,
                helper: helper,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, nil, nil, let counter?):
            SparkFormField(
                title: title,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (let title?, nil, nil, nil):
            SparkFormField(
                title: title,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, let description?, let helper?, let counter?):
            SparkFormField(
                description: description,
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, let description?, let helper?, nil):
            SparkFormField(
                description: description,
                helper: helper,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, let description?, nil, let counter?):
            SparkFormField(
                description: description,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, let description?, nil, nil):
            SparkFormField(
                description: description,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, nil, let helper?, let counter?):
            SparkFormField(
                helper: helper,
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, nil, let helper?, nil):
            SparkFormField(
                helper: helper,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, nil, nil, let counter?):
            SparkFormField(
                counter: counter,
                clearAction: clearAction,
                content: { self.component() }
            )
        case (nil, nil, nil, nil):
            SparkFormField(
                clearAction: clearAction,
                content: { self.component() }
            )
        }
    }

    private func counter() -> SparkFormFieldCounter? {
        guard self.model.isCounter, self.model.componentType.isSecondaryHelper else {
            return nil
        }

        return SparkFormFieldCounter(value: self.text.count, limit: self.model.counterLimit)
    }

    private func clearActionIfNeeded() -> (@MainActor () -> Void)? {
        guard self.model.isClearButton else {
            return nil
        }

        return { self.clearAction() }
    }

    private func clearAction() {
        self.checkboxSelectedIDs = []
        self.radioButtonSelectedID = nil
        self.stepperValue = 50
        self.text = ""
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
