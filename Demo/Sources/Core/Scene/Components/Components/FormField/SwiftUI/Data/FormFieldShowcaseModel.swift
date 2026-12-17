//
//  FormFieldShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFormField

/// The values used to display a form field in the documentation page.
@Observable
final class FormFieldShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var componentType: FormFieldComponentType = .textField
    var state: FormFieldState = .default
    var title: String = "My Title"
    var descriptionText: String = ""
    var isRequired: Bool = false
    var requiredStyle: FormFieldRequiredStyle = .default
    var helper: String = "My Helper"
    var isClearButton: Bool = false
    var isCounter: Bool = false

    let counterLimit: Int = 100

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    convenience init(
        title: String = "My Title",
        descriptionText: String = "",
        isRequired: Bool = false,
        isClearButton: Bool = false
    ) {
        self.init()
        self.title = title
        self.descriptionText = descriptionText
        self.isRequired = isRequired
        self.isClearButton = isClearButton
    }

    // MARK: - Static Properties

    /// A form field with all the contents (title, description, required, helper, counter and clear button).
    static var full: FormFieldShowcaseModel {
        let model = FormFieldShowcaseModel(
            descriptionText: "My Description",
            isRequired: true,
            isClearButton: true
        )
        model.isCounter = true
        return model
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? FormFieldShowcaseModel else {
            return
        }

        self.componentType = model.componentType
        self.state = model.state
        self.title = model.title
        self.descriptionText = model.descriptionText
        self.isRequired = model.isRequired
        self.requiredStyle = model.requiredStyle
        self.helper = model.helper
        self.isClearButton = model.isClearButton
        self.isCounter = model.isCounter
    }
}
