//
//  FormFieldRequired.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The required marker displayed after the title of the ``SparkFormField``.
struct FormFieldRequired: View {

    // MARK: - Properties

    @Environment(\.formFieldRequiredStyle) private var requiredStyle

    // MARK: - View

    var body: some View {
        Text(self.requiredStyle.text)
            .formFieldRequired()
            .accessibilityLabel(String.accessibilityLabelTitleRequire)
    }
}
