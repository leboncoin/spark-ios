//
//  View+IllustrationStyleExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 21/10/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import SwiftUI

// MARK: - View Modifier

private struct IllustrationStyleViewModifier: ViewModifier {

    // MARK: - View

    func body(content: Content) -> some View {
        ZStack {
            Image(.placeholder)
                .resizable()
                .aspectRatio(contentMode: .fit)

            content.frame(width: 50, height: 50)
        }
    }
}

// MARK: - View Extension

extension View {

    func illustrationStyle() -> some View {
        self.modifier(IllustrationStyleViewModifier())
    }
}
