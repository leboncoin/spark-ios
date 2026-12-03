//
//  LayoutSpacingItemView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

/// The spacing preview (displayed in the card and in the details).
struct LayoutSpacingItemView: View {

    // MARK: - Properties

    let viewModel: LayoutSpacingItemViewModel

    // MARK: - View

    var body: some View {
        Rectangle()
            .fill(.gray)
            .frame(width: self.viewModel.value, height: 20)
            .frame(height: 20)
    }
}
