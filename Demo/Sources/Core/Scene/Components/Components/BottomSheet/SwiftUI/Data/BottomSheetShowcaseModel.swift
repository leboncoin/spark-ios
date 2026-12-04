//
//  BottomSheetShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkComponentBottomSheet

/// The values used to display a bottom sheet in the documentation page.
@Observable
final class BottomSheetShowcaseModel: ComponentShowcaseModel {

    // MARK: - Properties

    var contentType: BottomSheetContentType = .shortText

    // MARK: - Initialization

    required init() {
        super.init()
    }

    // MARK: - Methods

    override func copy(from model: ComponentShowcaseModel) {
        super.copy(from: model)

        guard let model = model as? BottomSheetShowcaseModel else {
            return
        }

        self.contentType = model.contentType
    }
}
