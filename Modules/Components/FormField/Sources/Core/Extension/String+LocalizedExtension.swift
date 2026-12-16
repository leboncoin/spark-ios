//
//  String+LocalizedExtension.swift
//  SparkComponentFormField
//
//  Created by robin.lemaire on 16/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension String {

    // MARK: - Properties

    static var clear: String {
        return String(localized: "clear", bundle: .current)
    }

    static var required: String {
        return String(localized: "required", bundle: .current)
    }

    static var accessibilityLabelTitleRequire: String {
        return String(localized: "accessibility_label_title_require", bundle: .current)
    }

    // MARK: - Methods

    static func accessibilityLabelCounter(
        value: Int,
        limit: Int
    ) -> String {
        let stringKey = String(localized: "accessibility_label_counter", bundle: .current)
        return String(
            format: stringKey,
            value,
            limit
        )
    }
}
