//
//  FormFieldRequiredStyle.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The style of the required marker displayed after the title of the ``SparkFormField``.
public enum FormFieldRequiredStyle: CaseIterable {
    /// An asterisk: **\***.
    case asterisk
    /// The localized text: **(required)** / **(obligatoire)**.
    case text

    // MARK: - Properties

    /// The default case. Equals to **.asterisk**.
    public static let `default`: Self = .asterisk

    /// The text of the required marker displayed after the title.
    var text: String {
        return switch self {
        case .asterisk: "*"
        case .text: .required
        }
    }
}
