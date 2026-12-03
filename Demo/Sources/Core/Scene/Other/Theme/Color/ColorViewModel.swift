//
//  ColorViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

final class ColorViewModel: ObservableObject {

    // MARK: - Properties

    @Published private(set) var sections = [ThemeTokenSection<ColorItemViewModel>]()

    var theme: (any Theme)? {
        didSet {
            self.updateSections()
        }
    }

    // MARK: - Methods

    private func updateSections() {
        guard let theme = self.theme else {
            return
        }

        self.sections = ColorSectionType.allCases.map {
            let viewModel = $0.viewModel(theme: theme)
            return ThemeTokenSection(
                title: viewModel.name,
                items: Array(viewModel.itemViewModels.joined())
            )
        }
    }
}
