//
//  FormFieldAccessibilityIdentifier.swift
//  SparkComponentFormField
//
//  Created by alican.aycil on 30.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation

/// The accessibility identifiers for the form field.
public enum FormFieldAccessibilityIdentifier {

    // MARK: - Properties

    /// The accessibility identifier for the form field view.
    public static let formField = "spark-formfield"
    /// The accessibility identifier for the form field title.
    @available(*, deprecated, message: "Replaced by formFieldTitle")
    public static let formFieldLabel = FormFieldAccessibilityIdentifier.formFieldTitle

    /// The accessibility identifier for the form field title.
    public static let formFieldTitle = "spark-formfield-title"
    /// The accessibility identifier for the form field clear button.
    public static let formFieldClearButton = "spark-formfield-clear-button"
    /// The accessibility identifier for the form field description.
    public static let formFieldDescription = "spark-formfield-description"
    /// The accessibility identifier for the form field helper image.
    public static let formFieldHelperImage = "spark-formfield-helper-image"
    /// The accessibility identifier for the form field helper message.
    public static let formFieldHelperMessage = "spark-formfield-helper-message"
    /// The accessibility identifier for the form field secondary helper message.
    public static let formFieldSecondaryHelperMessage = "spark-formfield-secondary-helper-message"
    /// The accessibility identifier for the form field counter.
    public static let formFieldCounter = "spark-formfield-counter"
}
