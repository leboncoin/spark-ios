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
    var feedbackState: FormFieldFeedbackState = .default
    var title: String = "My Title"
    var isRequired: Bool = false
    var helper: String = "My Helper"
    var helperIcon: Iconography?
    var clearButtonIcon: Iconography?
    var clearButtonTitle: String = ""
    var isCounter: Bool = false

    let counterLimit: Int = 100

    // MARK: - Accessibility Properties

    var titleAccessibilityLabel: String = ""
    var clearButtonAccessibilityLabel: String = ""
    var helperAccessibilityLabel: String = ""
    var secondaryHelperAccessibilityLabel: String = ""
    var secondaryHelperAccessibilityValue: String = ""

    // MARK: - Initialization

    required init() {
        super.init()

        self.isEnabled.showInShowcase = true
    }

    convenience init(
        clearButtonIcon: Iconography? = nil,
        isCounter: Bool = false
    ) {
        self.init()
        self.clearButtonIcon = clearButtonIcon
        self.isCounter = isCounter
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? FormFieldShowcaseModel else {
            return
        }

        self.componentType = model.componentType
        self.feedbackState = model.feedbackState
        self.title = model.title
        self.isRequired = model.isRequired
        self.helper = model.helper
        self.helperIcon = model.helperIcon
        self.clearButtonIcon = model.clearButtonIcon
        self.clearButtonTitle = model.clearButtonTitle
        self.isCounter = model.isCounter
        self.titleAccessibilityLabel = model.titleAccessibilityLabel
        self.clearButtonAccessibilityLabel = model.clearButtonAccessibilityLabel
        self.helperAccessibilityLabel = model.helperAccessibilityLabel
        self.secondaryHelperAccessibilityLabel = model.secondaryHelperAccessibilityLabel
        self.secondaryHelperAccessibilityValue = model.secondaryHelperAccessibilityValue
    }
}
