//
//  DimItemView.swift
//  SparkDemo
//
//  Created by louis.borlee on 22/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

/// The dim preview (displayed in the card and in the details).
struct DimItemView: View {

    // MARK: - Properties

    let viewModel: DimItemViewModel

    // MARK: - View

    var body: some View {
        RoundedRectangle(cornerRadius: Radius.small.rawValue)
            .fill(.gray)
            .frame(height: 50)
            .opacity(self.viewModel.value)
    }
}
