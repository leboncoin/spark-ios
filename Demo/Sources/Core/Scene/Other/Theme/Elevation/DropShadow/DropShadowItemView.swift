//
//  DropShadowItemView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 04/09/2026.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

/// The drop shadow preview (displayed in the card and in the details).
struct DropShadowItemView: View {

    // MARK: - Properties

    let itemViewModel: DropShadowItemViewModel
    let backgroundColor: Color

    // MARK: - View

    var body: some View {
        RoundedRectangle(cornerRadius: Radius.small.rawValue)
            .fill(self.backgroundColor)
            .frame(height: 50)
            .shadow(self.itemViewModel.shadow)
            .padding(.vertical, Spacing.medium.rawValue)
    }
}
