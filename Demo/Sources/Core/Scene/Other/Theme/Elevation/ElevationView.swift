//
//  ElevationView.swift
//  SparkDemo
//
//  Created by louis.borlee on 30/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct ElevationView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    @ObservedObject private var viewModel = DropShadowViewModel()

    // MARK: - View

    var body: some View {
        ThemeTokenListView(
            title: .themeElevation,
            sections: [.init(title: .themeDropShadow, items: self.viewModel.itemViewModels)]
        ) {
            DropShadowItemView(
                itemViewModel: $0,
                backgroundColor: self.theme.value.colors.main.main.color
            )
        }
        .onChange(of: self.theme, initial: true) {
            self.viewModel.theme = self.theme.value
        }
    }
}
