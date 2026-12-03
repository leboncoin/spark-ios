//
//  ThemeView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 02/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct ThemeView: View {

    // MARK: - Properties

    let theme: any Theme

    // MARK: - Enum

    enum Styles: String, CaseIterable, Hashable {
        case border
        case colors
        case dims
        case elevation
        case layout
        case typography

        var name: String {
            return switch self {
            case .border: .themeBorder
            case .colors: .themeColors
            case .dims: .themeDims
            case .elevation: .themeElevation
            case .layout: .themeLayout
            case .typography: .themeTypography
            }
        }
    }

    // MARK: - View

    var body: some View {
        List(Styles.allCases, id: \.self) { component in
            NavigationLink(component.name, value: component)
        }
        .navigationDestination(for: Styles.self, destination: { component in
            Group {
                switch component {
                case .border: BorderView()
                case .colors: ColorView()
                case .dims: DimsView()
                case .elevation: ElevationView()
                case .layout: LayoutView()
                case .typography: TypographyView()
                }
            }
            .sparkTheme(self.theme)
        })
    }
}
