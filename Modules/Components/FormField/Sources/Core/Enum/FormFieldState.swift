//
//  FormFieldState.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkResources

/// The validation state of the ``SparkFormField``.
/// It changes the color and the icon of the helper.
public enum FormFieldState: CaseIterable {
    /// No validation state. The helper has no icon.
    case `default`
    /// Info state. The helper has an info icon.
    case info
    /// Success state. The helper has a check icon.
    case success
    /// Alert state. The helper has a warning icon.
    case alert
    /// Error state. The helper uses the error color with an alert icon.
    case error

    // MARK: - Properties

    /// The icon displayed before the helper.
    var helperImage: Image? {
        return switch self {
        case .default: nil
        case .info: Image(spark: \.infoOutline)
        case .success: Image(spark: \.check)
        case .alert: Image(spark: \.warningOutline)
        case .error: Image(spark: \.alertOutline)
        }
    }
}
