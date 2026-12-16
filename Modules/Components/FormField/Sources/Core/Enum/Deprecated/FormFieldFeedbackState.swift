//
//  FormFieldFeedbackState.swift
//  SparkComponentFormField
//
//  Created by alican.aycil on 31.01.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation

/// The various intent color a formfield may have.
@available(*, deprecated, message: "Use FormFieldState with SparkFormField instead")
public enum FormFieldFeedbackState: CaseIterable {
    case `default`
    case error
}
