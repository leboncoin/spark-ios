//
//  ColorView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 08/02/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct ColorView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    @ObservedObject private var viewModel = ColorViewModel()

    // MARK: - View

    var body: some View {
        ThemeTokenListView(
            title: .themeColors,
            sections: self.viewModel.sections,
            isSearchable: true
        ) {
            ColorItemView(viewModel: $0)
        }
        .onChange(of: self.theme, initial: true) {
            self.viewModel.theme = self.theme.value
        }
    }
}
