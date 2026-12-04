//
//  BorderView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 08/02/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct BorderView: View {

    // MARK: - Properties

    @Environment(\.theme) private var theme

    @ObservedObject private var viewModel = BorderViewModel()

    // MARK: - View

    var body: some View {
        ThemeTokenListView(title: .themeBorder, sections: self.viewModel.sections) {
            BorderItemView(viewModel: $0)
        }
        .onChange(of: self.theme, initial: true) {
            self.viewModel.theme = self.theme.value
        }
    }
}
