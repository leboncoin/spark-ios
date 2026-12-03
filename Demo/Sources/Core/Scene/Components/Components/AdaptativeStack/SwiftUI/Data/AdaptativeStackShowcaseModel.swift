//
//  AdaptativeStackShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 30/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The values used to display an adaptative stack in the documentation page.
@Observable
final class AdaptativeStackShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var text1: String = "My first text"
    var text2: String = "My second text"
    var text3: String = "My last text"
    var axis: AdaptiveStackAxis = .horizontal
    var alignment: AdaptiveStackAlignment = .center
    var spacing: CGFloat = 8
    var accessibilityAlignment: AdaptiveStackAlignment = .center
    var accessibilitySpacing: CGFloat = 8
    var showAccessibilityStack: Bool?

    // MARK: - Initialization

    required init() {
        super.init()
    }

    convenience init(
        axis: AdaptiveStackAxis = .horizontal,
        showAccessibilityStack: Bool? = nil
    ) {
        self.init()
        self.axis = axis
        self.showAccessibilityStack = showAccessibilityStack
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? AdaptativeStackShowcaseModel else {
            return
        }

        self.text1 = model.text1
        self.text2 = model.text2
        self.text3 = model.text3
        self.axis = model.axis
        self.alignment = model.alignment
        self.spacing = model.spacing
        self.accessibilityAlignment = model.accessibilityAlignment
        self.accessibilitySpacing = model.accessibilitySpacing
        self.showAccessibilityStack = model.showAccessibilityStack
    }
}
