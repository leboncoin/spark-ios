//
//  BorderViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

final class BorderViewModel: ObservableObject {

    // MARK: - Properties

    @Published private(set) var sections = [ThemeTokenSection<BorderItemViewModel>]()

    var theme: (any Theme)? {
        didSet {
            self.updateSections()
        }
    }

    // MARK: - Methods

    private func updateSections() {
        guard let border = self.theme?.border else {
            return
        }

        let widths: [(String, CGFloat)] = [
            ("none", border.width.none),
            ("small", border.width.small),
            ("medium", border.width.medium)
        ]

        let radii: [(String, CGFloat)] = [
            ("none", border.radius.none),
            ("small", border.radius.small),
            ("medium", border.radius.medium),
            ("large", border.radius.large),
            ("xLarge", border.radius.xLarge),
            ("full", border.radius.full)
        ]

        let widthSections = widths.map { widthName, width in
            ThemeTokenSection(
                title: "\(widthName) width",
                items: radii.map { radiusName, radius in
                    BorderItemViewModel(widthName: widthName, width: width, radiusName: radiusName, radius: radius)
                }
            )
        }

        let highlightedSection = ThemeTokenSection(
            title: "isHighlighted",
            items: widths.map { widthName, width in
                BorderItemViewModel(
                    widthName: widthName,
                    width: width,
                    radiusName: "large",
                    radius: border.radius.large,
                    isHighlighted: true
                )
            }
        )

        self.sections = widthSections + [highlightedSection]
    }
}
